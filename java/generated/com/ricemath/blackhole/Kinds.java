package com.ricemath.blackhole;

/** The names of the status codes of the C library. Written by tools/gen_java.py from capi/include/ricemath_blackhole.h. Do not edit. */
final class Kinds {
    private Kinds() {
    }

    /**
     * The name of a status code.
     *
     * @param status the status that a C call returned
     * @return the kind name, or Status plus the number for an unknown code
     */
    static String name(int status) {
        return switch (status) {
            case 1 -> "NullPointer";
            case 2 -> "Internal";
            case 3 -> "BadArgument";
            case 4 -> "BufferTooSmall";
            case 10 -> "OutOfRange";
            case 11 -> "NotFinite";
            case 20 -> "BadStdDev";
            case 21 -> "BadCorrelation";
            case 22 -> "Unavailable";
            case 30 -> "UnknownKey";
            case 31 -> "UnknownSet";
            case 32 -> "BadNumber";
            case 33 -> "OutOfRange";
            case 34 -> "NegativeStdDev";
            case 35 -> "BadSyntax";
            case 36 -> "TooDeep";
            case 37 -> "DuplicateKey";
            case 38 -> "DuplicateSection";
            case 39 -> "NotSupported";
            default -> "Status" + status;
        };
    }
}
