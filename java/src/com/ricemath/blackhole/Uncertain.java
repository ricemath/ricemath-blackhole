package com.ricemath.blackhole;

/**
 * A result with its standard deviation.
 *
 * @param value the value
 * @param stdDev the standard deviation
 * @param warning the warning, or null
 * @param gradient the partial derivatives for each input (a propagate call), or null
 */
public record Uncertain(double value, double stdDev, Warning warning, double[] gradient) {
    /**
     * Makes the input of a next call from this result.
     *
     * @return the value with its standard deviation
     */
    public Measured measured() {
        return new Measured(value, stdDev);
    }
}
