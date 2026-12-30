<?php

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** A block of settings. A function with the suffix `_with` takes it as the first argument. */
final class Settings
{
    public const ENV_PREFIX = 'RICEMATH_BLACKHOLE_';

    private function __construct(private readonly \FFI\CData $block, private readonly \FFI\CData $pointer)
    {
    }

    /** Make the default settings of the library. */
    public static function defaults(): self
    {
        $ffi = Native::ffi();
        $size = $ffi->new('size_t');
        $align = $ffi->new('size_t');
        Native::raw('settings_size', [\FFI::addr($size)]);
        Native::raw('settings_align', [\FFI::addr($align)]);
        if ((int) $align->cdata > 8) {
            Native::bad('settings', 'the alignment of the settings block is more than 8');
        }
        $block = $ffi->new('uint64_t[' . intdiv((int) $size->cdata + 7, 8) . ']');
        $pointer = $ffi->cast('rm_blackhole_settings*', \FFI::addr($block[0]));
        Native::run('settings_default', [$pointer]);
        return new self($block, $pointer);
    }

    /** Make the settings from the variables of an environment (an array name to value). */
    public static function fromEnv(array $environment): self
    {
        $settings = self::defaults();
        $settings->applyEnv($environment);
        return $settings;
    }

    /** Return the C pointer of the block (for the package). */
    public function pointer(): \FFI\CData
    {
        return $this->pointer;
    }

    /** Apply a YAML text; return the number of keys applied. */
    public function applyYaml(string $text): int
    {
        return $this->applyText('settings_apply_yaml', $text);
    }

    /** Apply the text of a `.env` file; return the number of lines applied. */
    public function applyEnvText(string $text): int
    {
        return $this->applyText('settings_apply_env_text', $text);
    }

    private function applyText(string $name, string $text): int
    {
        [$buffer, $length] = Native::bytes($text);
        $applied = Native::ffi()->new('size_t');
        Native::run($name, [$this->pointer, $buffer, $length, \FFI::addr($applied)]);
        return (int) $applied->cdata;
    }

    /** Apply the variables that start with RICEMATH_BLACKHOLE_; return how many were used. */
    public function applyEnv(array $environment): int
    {
        $count = 0;
        foreach ($environment as $name => $value) {
            [$nameBuffer, $nameLength] = Native::bytes((string) $name);
            [$valueBuffer, $valueLength] = Native::bytes((string) $value);
            $used = Native::ffi()->new('int32_t');
            Native::run('settings_apply_env_var', [
                $this->pointer, $nameBuffer, $nameLength, $valueBuffer, $valueLength, \FFI::addr($used),
            ]);
            $count += (int) $used->cdata;
        }
        return $count;
    }

    /** Read one setting. */
    public function get(string $key): Measured
    {
        [$buffer, $length] = Native::bytes($key);
        $out = Native::ffi()->new('rm_blackhole_measured');
        Native::run('settings_get', [$this->pointer, $buffer, $length, \FFI::addr($out)]);
        return new Measured((float) $out->value, (float) $out->std_dev);
    }

    /** Set one setting. */
    public function set(string $key, float $value, float $stdDev = 0.0): void
    {
        [$buffer, $length] = Native::bytes($key);
        Native::run('settings_set', [$this->pointer, $buffer, $length, $value, $stdDev]);
    }

    /** Set one setting to an exact fraction. */
    public function setFraction(string $key, int $numerator, int $denominator): void
    {
        [$buffer, $length] = Native::bytes($key);
        Native::run('settings_set_fraction', [$this->pointer, $buffer, $length, $numerator, $denominator]);
    }

    /** Set one setting to a named value of a calibration set. */
    public function setNamed(string $key, string $setKey): void
    {
        [$buffer, $length] = Native::bytes($key);
        [$setBuffer, $setLength] = Native::bytes($setKey);
        Native::run('settings_set_named', [$this->pointer, $buffer, $length, $setBuffer, $setLength]);
    }

    /** Write the settings as YAML text. */
    public function yaml(): string
    {
        $capacity = 8192;
        while (true) {
            $buffer = Native::ffi()->new('uint8_t[' . $capacity . ']');
            $needed = Native::ffi()->new('size_t');
            try {
                Native::run('settings_yaml', [$this->pointer, $buffer, $capacity, \FFI::addr($needed)]);
                return Native::text($buffer, (int) $needed->cdata);
            } catch (BlackholeException $e) {
                if ($e->kind !== Kind::BufferTooSmall) {
                    throw $e;
                }
                $capacity = max((int) $needed->cdata, $capacity * 2);
            }
        }
    }

    /** Return the fingerprint of the settings as 16 hexadecimal digits. */
    public function fingerprint(): string
    {
        $out = Native::ffi()->new('uint64_t');
        Native::run('settings_fingerprint', [$this->pointer, \FFI::addr($out)]);
        return sprintf('%016x', (int) $out->cdata);
    }

    /** Check the settings; throw BlackholeException when they are not valid. */
    public function validate(): void
    {
        Native::run('settings_validate', [$this->pointer]);
    }

    /** Return one array (key, unit, citation, locator, text, exact) for each setting. */
    public static function info(): array
    {
        $count = self::count();
        $list = [];
        for ($i = 0; $i < $count; $i++) {
            $out = Native::ffi()->new('rm_blackhole_info');
            Native::run('settings_info', [$i, \FFI::addr($out)]);
            $list[] = [
                'key' => Native::text($out->key, (int) $out->key_len),
                'unit' => Native::text($out->unit, (int) $out->unit_len),
                'citation' => Native::text($out->citation, (int) $out->citation_len),
                'locator' => Native::text($out->locator, (int) $out->locator_len),
                'text' => Native::text($out->text, (int) $out->text_len),
                'exact' => (int) $out->exact !== 0,
            ];
        }
        return $list;
    }

    private static function count(): int
    {
        $count = Native::ffi()->new('size_t');
        Native::raw('settings_info_count', [\FFI::addr($count)]);
        return (int) $count->cdata;
    }
}
