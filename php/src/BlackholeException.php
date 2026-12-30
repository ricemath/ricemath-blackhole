<?php

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** The error of a call. The fields are the error detail of the C library. */
final class BlackholeException extends \RuntimeException
{
    public function __construct(
        public readonly Kind $kind,
        public readonly string $argument = '',
        public readonly string $reason = '',
        public readonly int $textLine = 0,
        public readonly int $start = 0,
        public readonly int $end = 0,
    ) {
        parent::__construct(sprintf('%s: %s (%s)', $kind->name, $argument, $reason));
    }
}
