<?php

declare(strict_types=1);

// Helpers of the test programs. A failed check prints the reason and ends with exit code 1.
// Any PHP message (notice, warning, deprecation) is a failure too.

require_once dirname(__DIR__) . '/src/autoload.php';

set_error_handler(static function (int $level, string $message, string $file, int $line): bool {
    fwrite(STDERR, "FAIL: PHP message: $message in $file:$line\n");
    exit(1);
});

function root(): string
{
    return dirname(__DIR__, 2);
}

function require_ok(bool $ok, string $message): void
{
    if (!$ok) {
        fwrite(STDERR, "FAIL: $message\n");
        exit(1);
    }
}

function finish(string $name, int $count): void
{
    echo "$name: passed ($count checks)\n";
}

/** Return the names of the functions of the C header (without the prefix rm_blackhole_). */
function header_names(): array
{
    $text = (string) file_get_contents(root() . '/capi/include/ricemath_blackhole.h');
    preg_match_all('/^int32_t rm_blackhole_(\w+)\(/m', $text, $found);
    return $found[1];
}

/** Keep names covered by PHP; defer C number forms only when their plain export exists. */
function package_names(array $names): array
{
    return array_values(array_filter($names, static function (string $name) use ($names): bool {
        $plain = preg_replace('/_(f32|ratio|i64)$/', '', $name);
        return $plain === $name || !in_array($plain, $names, true);
    }));
}

/** Return the number of a text: the words inf and nan are read, as in the data files. */
function number(string $text): float
{
    return match (strtolower(trim($text))) {
        'inf', '+inf', 'infinity' => INF,
        '-inf', '-infinity' => -INF,
        'nan', '-nan' => NAN,
        default => (float) $text,
    };
}

/** Return the kind of the error that a call throws, or null when it does not throw. */
function error_of(callable $call): ?RiceMath\Blackhole\BlackholeException
{
    try {
        $call();
    } catch (RiceMath\Blackhole\BlackholeException $e) {
        return $e;
    }
    return null;
}
