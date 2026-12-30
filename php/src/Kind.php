<?php
// Written by tools/gen_php.py from capi/include/ricemath_blackhole.h. DO NOT EDIT.

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** The kind of an error: the status of the C library. */
enum Kind: int
{
    case LibraryNotFound = -1;
    case NullPointer = 1;
    case Internal = 2;
    case BadArgument = 3;
    case BufferTooSmall = 4;
    case OutOfRange = 10;
    case NotFinite = 11;
    case BadStdDev = 20;
    case BadCorrelation = 21;
    case Unavailable = 22;
    case UnknownKey = 30;
    case UnknownSet = 31;
    case BadNumber = 32;
    case ConfigOutOfRange = 33;
    case NegativeStdDev = 34;
    case BadSyntax = 35;
    case TooDeep = 36;
    case DuplicateKey = 37;
    case DuplicateSection = 38;
    case NotSupported = 39;

    /** Return the kind of a status; an unknown status is Internal. */
    public static function fromStatus(int $status): self
    {
        return self::tryFrom($status) ?? self::Internal;
    }
}
