<?php
// Written by tools/gen_php.py from capi/include/ricemath_blackhole.h. DO NOT EDIT.

declare(strict_types=1);

namespace RiceMath\Blackhole;

/** The kind of the note (warning) of an uncertain result. */
enum WarningKind: int
{
    case None = 0;
    case NearLimit = 1;
    case OutsideCalibration = 2;
}
