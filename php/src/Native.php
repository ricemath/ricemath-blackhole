<?php

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** The link to the C library: loader, memory for one call, and the read of a result. */
final class Native
{
    private static ?\FFI $ffi = null;

    private function __construct()
    {
    }

    /** Return the names of the library file for this system. */
    public static function fileName(): string
    {
        return match (PHP_OS_FAMILY) {
            'Windows' => 'ricemath_blackhole_capi.dll',
            'Darwin' => 'libricemath_blackhole_capi.dylib',
            default => 'libricemath_blackhole_capi.so',
        };
    }

    /** Return the places to try, in order: the variable, the folder php/lib/, the system search. */
    public static function candidates(): array
    {
        $list = [];
        $env = getenv('RICEMATH_BLACKHOLE_LIB');
        if (is_string($env) && $env !== '') {
            $list[] = $env;
        }
        $list[] = dirname(__DIR__) . '/lib/' . self::fileName();
        $list[] = self::fileName();
        return $list;
    }

    /** Load the C library from the first place of the list that works. */
    public static function loadFrom(array $candidates): \FFI
    {
        $declarations = (string) file_get_contents(__DIR__ . '/declarations.h');
        $tried = [];
        foreach ($candidates as $path) {
            if (str_contains($path, '/') && !is_file($path)) {
                $tried[] = $path . ' (no such file)';
                continue;
            }
            try {
                return \FFI::cdef($declarations, $path);
            } catch (\FFI\Exception $e) {
                $tried[] = $path . ' (' . $e->getMessage() . ')';
            }
        }
        throw new BlackholeException(
            Kind::LibraryNotFound,
            'RICEMATH_BLACKHOLE_LIB',
            'tried: ' . implode('; ', $tried),
        );
    }

    /** Return the FFI object; the first call loads the library. */
    public static function ffi(): \FFI
    {
        return self::$ffi ??= self::loadFrom(self::candidates());
    }

    /** Forget the loaded library (for tests of the loader). */
    public static function reset(): void
    {
        self::$ffi = null;
    }

    /** Make a C buffer with the bytes of a text; return the buffer and the length. */
    public static function bytes(string $text): array
    {
        $length = strlen($text);
        $buffer = self::ffi()->new('uint8_t[' . max(1, $length) . ']');
        if ($length > 0) {
            \FFI::memcpy($buffer, $text, $length);
        }
        return [$buffer, $length];
    }

    /** Make a C array of doubles. */
    public static function doubles(array $values): \FFI\CData
    {
        $array = self::ffi()->new('double[' . max(1, count($values)) . ']');
        $index = 0;
        foreach ($values as $value) {
            $array[$index++] = (float) $value;
        }
        return $array;
    }

    /** Read a text from a pointer and a length. */
    public static function text(?\FFI\CData $pointer, int $length): string
    {
        if ($pointer === null || $length === 0) {
            return '';
        }
        return \FFI::string($pointer, $length);
    }

    /** Call a C function. The last argument is a new detail block; throw when the status is not 0. */
    public static function run(string $name, array $args): void
    {
        $ffi = self::ffi();
        $detail = $ffi->new('rm_blackhole_detail');
        $args[] = \FFI::addr($detail);
        $function = 'rm_blackhole_' . $name;
        $status = (int) $ffi->$function(...$args);
        if ($status === 0) {
            return;
        }
        throw new BlackholeException(
            Kind::fromStatus($status),
            self::text($detail->argument, (int) $detail->argument_len),
            self::text($detail->reason, (int) $detail->reason_len),
            (int) $detail->line,
            (int) $detail->start,
            (int) $detail->end,
        );
    }

    /** Call a function that has no detail block and cannot fail. */
    public static function raw(string $name, array $args): int
    {
        $function = 'rm_blackhole_' . $name;
        return (int) self::ffi()->$function(...$args);
    }

    /** Throw the error that the library would give for a wrong argument of the caller. */
    public static function bad(string $argument, string $reason): never
    {
        throw new BlackholeException(Kind::BadArgument, $argument, $reason);
    }

    /** Return the first arguments of a call: settings and mode key. */
    private static function head(?Settings $settings, ?string $mode): array
    {
        $args = [];
        if ($settings !== null) {
            $args[] = $settings->pointer();
        }
        if ($mode !== null) {
            [$buffer, $length] = self::bytes($mode);
            array_push($args, $buffer, $length);
        }
        return $args;
    }

    /** Call a plain function. */
    public static function plain(string $name, ?Settings $settings, ?string $mode, array $inputs): float
    {
        $out = self::ffi()->new('double');
        $args = self::head($settings, $mode);
        foreach ($inputs as $value) {
            $args[] = $value;
        }
        $args[] = \FFI::addr($out);
        self::run($name, $args);
        return (float) $out->cdata;
    }

    /** Make the by-value argument of a C function from a Measured. */
    private static function measured(Measured $value): \FFI\CData
    {
        $cell = self::ffi()->new('rm_blackhole_measured');
        $cell->value = $value->value;
        $cell->std_dev = $value->stdDev;
        return $cell;
    }

    /** Read the result block of an uncertain call. */
    private static function uncertainOf(\FFI\CData $out, ?array $gradient): Uncertain
    {
        $kind = (int) $out->warning_kind;
        $warning = $kind === 0 ? null : new Warning(
            WarningKind::from($kind),
            self::text($out->warning_input, (int) $out->warning_input_len),
        );
        return new Uncertain((float) $out->value, (float) $out->std_dev, $warning, $gradient);
    }

    /** Call a `_u` function. */
    public static function uncertain(string $name, ?Settings $settings, ?string $mode, array $inputs): Uncertain
    {
        $out = self::ffi()->new('rm_blackhole_uncertain');
        $args = self::head($settings, $mode);
        foreach ($inputs as $value) {
            $args[] = self::measured($value);
        }
        $args[] = \FFI::addr($out);
        self::run($name, $args);
        return self::uncertainOf($out, null);
    }

    /** Call a `_propagate` function with the arrays of values, deviations and the correlation matrix. */
    public static function propagate(
        string $name,
        ?Settings $settings,
        ?string $mode,
        int $count,
        array $values,
        array $stdDevs,
        ?array $correlation,
    ): Uncertain {
        if (count($values) !== $count || count($stdDevs) !== $count) {
            self::bad('values', "the function has $count inputs");
        }
        $flat = null;
        if ($correlation !== null) {
            $flat = [];
            foreach ($correlation as $row) {
                if (!is_array($row) || count($row) !== $count) {
                    self::bad('correlation', "the matrix is $count by $count");
                }
                array_push($flat, ...array_values($row));
            }
            if (count($flat) !== $count * $count) {
                self::bad('correlation', "the matrix is $count by $count");
            }
        }
        $out = self::ffi()->new('rm_blackhole_uncertain');
        $gradient = self::doubles(array_fill(0, $count, 0.0));
        $args = self::head($settings, $mode);
        array_push(
            $args,
            self::doubles(array_values($values)),
            self::doubles(array_values($stdDevs)),
            $flat === null ? null : self::doubles($flat),
            $gradient,
            \FFI::addr($out),
        );
        self::run($name, $args);
        $list = [];
        for ($i = 0; $i < $count; $i++) {
            $list[] = (float) $gradient[$i];
        }
        return self::uncertainOf($out, $list);
    }

    /** Call a batch function: one array for each input; return the array of results. */
    public static function batch(string $name, ?Settings $settings, array $columns): array
    {
        $length = count($columns[0] ?? []);
        $args = self::head($settings, null);
        foreach ($columns as $column) {
            if (count($column) !== $length) {
                self::bad('len', 'the arrays have different lengths');
            }
            $args[] = self::doubles(array_values($column));
        }
        $out = self::doubles(array_fill(0, $length, 0.0));
        array_push($args, $length, $out, $length);
        self::run($name, $args);
        $list = [];
        for ($i = 0; $i < $length; $i++) {
            $list[] = (float) $out[$i];
        }
        return $list;
    }
}
