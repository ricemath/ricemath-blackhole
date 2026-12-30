<?php

declare(strict_types=1);

namespace RiceMath\Blackhole;

/**
 * A result with its standard deviation.
 *
 * `warning` is null, or the note of the library. `gradient` has the partial derivatives of the
 * result for each input (only for the `_propagate` forms, else null).
 */
final readonly class Uncertain
{
    /** @param list<float>|null $gradient */
    public function __construct(
        public float $value,
        public float $stdDev,
        public ?Warning $warning = null,
        public ?array $gradient = null,
    ) {
    }

    /** Return the result as an input for the next call. */
    public function measured(): Measured
    {
        return new Measured($this->value, $this->stdDev);
    }
}
