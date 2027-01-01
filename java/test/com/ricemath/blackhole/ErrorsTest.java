package com.ricemath.blackhole;

import java.lang.reflect.Method;
import java.util.Arrays;

/** One invalid input for each function: the caller gets the kind and the argument name; the process goes on. */
public final class ErrorsTest {
    private ErrorsTest() {
    }

    /**
     * Runs the test.
     *
     * @param args not used
     * @throws Throwable when a check fails
     */
    public static void main(String[] args) throws Throwable {
        int count = 0;
        for (String name : Check.headerNames(Check.root().resolve("capi/include/ricemath_blackhole.h"))) {
            if (name.endsWith("_u") || name.endsWith("_propagate")) {
                continue;
            }
            Method m = Check.plain(name);
            if (m == null && java.nio.file.Files.readString(Check.root().resolve("java/README.md"))
                    .contains("Not provided: `" + name + "`: ")) {
                continue; // CoverageTest verifies each explicitly documented exclusion.
            }
            Check.require(m != null, "no plain method " + name);
            int n = m.getParameterCount() - (m.getParameterTypes().length > 0 && m.getParameterTypes()[0] == String.class ? 1 : 0);
            for (int bad = 0; bad < n; bad++) {
                double[] in = new double[n];
                Arrays.fill(in, 1.0);
                in[bad] = Double.NaN;
                try {
                    Check.call(m, "berti06_l2_m2_n0", in);
                    Check.require(false, name + " accepted NaN");
                } catch (BlackholeException e) {
                    Check.require(e.kind().equals("NotFinite") || e.kind().equals("OutOfRange"), name + ": kind " + e.kind());
                    Check.require(!e.argument().isEmpty() && !e.reason().isEmpty(), name + ": no argument or reason");
                }
                count++;
            }
        }
        BlackholeException e = null;
        try {
            Blackhole.kerr_isco_radius_rg(2.0);
        } catch (BlackholeException caught) {
            e = caught;
        }
        Check.require(e != null && e.kind().equals("OutOfRange") && e.argument().equals("spin"), "spin 2: " + e);
        Check.require(Blackhole.kerr_isco_radius_rg(0.0) == 6.0, "the process goes on after an error");
        Check.finish("errors", count);
    }
}
