<?php

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** The note of an uncertain result: the kind, and the name of the input that caused it. */
final readonly class Warning
{
    public function __construct(public WarningKind $kind, public string $input)
    {
    }
}
