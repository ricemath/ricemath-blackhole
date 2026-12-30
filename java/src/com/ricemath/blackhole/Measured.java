package com.ricemath.blackhole;

/**
 * A number with its standard deviation.
 *
 * @param value the value
 * @param stdDev the standard deviation (0 for an exact number)
 */
public record Measured(double value, double stdDev) {
    /**
     * Makes an exact number.
     *
     * @param value the value
     */
    public Measured(double value) {
        this(value, 0.0);
    }
}
