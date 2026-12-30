<?php

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** An input with its standard deviation. A standard deviation of 0.0 means an exact input. */
final readonly class Measured
{
    public function __construct(public float $value, public float $stdDev = 0.0)
    {
    }
}
