package com.ricemath.blackhole;

/**
 * A warning of an uncertain result.
 *
 * @param kind NearLimit or OutsideCalibration
 * @param input the name of the input that causes the warning
 */
public record Warning(String kind, String input) {
}
