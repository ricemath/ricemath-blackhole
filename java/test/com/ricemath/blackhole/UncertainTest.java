package com.ricemath.blackhole;

/** The forms with a standard deviation and with a correlation; four threads. */
public final class UncertainTest {
    private UncertainTest() {
    }

    /**
     * Runs the test.
     *
     * @param args not used
     * @throws Exception when a check fails
     */
    public static void main(String[] args) throws Exception {
        double plain = Blackhole.kerr_orbital_frequency_hz(1e6, 0.5, 6.0);
        Uncertain exact = Blackhole.kerr_orbital_frequency_hz_u(new Measured(1e6), new Measured(0.5), new Measured(6.0));
        Check.require(exact.value() == plain && exact.stdDev() == 0.0 && exact.gradient() == null, "exact input");
        Uncertain u = Blackhole.kerr_orbital_frequency_hz_u(new Measured(1e6, 1e5), new Measured(0.5, 0.1), new Measured(6.0));
        Check.require(u.stdDev() > 0.0, "std dev");
        double[][] identity = {{1, 0, 0}, {0, 1, 0}, {0, 0, 1}};
        Uncertain p = Blackhole.kerr_orbital_frequency_hz_propagate(new double[] {1e6, 0.5, 6.0},
            new double[] {1e5, 0.1, 0.0}, identity);
        Check.require(p.gradient().length == 3 && Math.abs(p.stdDev() - u.stdDev()) <= 1e-9 * u.stdDev(), "propagate");
        try {
            Blackhole.kerr_orbital_frequency_hz_propagate(new double[] {1e6, 0.5, 6.0}, new double[] {1, 1, 1},
                new double[][] {{1.0}});
            Check.require(false, "bad matrix accepted");
        } catch (BlackholeException e) {
            Check.require(e.argument().equals("correlation"), "matrix error " + e);
        }
        Thread[] threads = new Thread[4];
        double[] sums = new double[4];
        for (int t = 0; t < 4; t++) {
            int id = t;
            threads[t] = new Thread(() -> {
                double sum = 0;
                for (int i = 0; i < 200; i++) {
                    sum += Blackhole.kerr_orbital_frequency_hz(1e6, 0.5, 6.0)
                        + Blackhole.kerr_orbital_frequency_hz_u(new Measured(1e6, 1e5), new Measured(0.5), new Measured(6.0)).stdDev();
                }
                sums[id] = sum;
            });
            threads[t].start();
        }
        for (Thread t : threads) {
            t.join();
        }
        for (double s : sums) {
            Check.require(s == sums[0], "threads differ");
        }
        Check.finish("uncertain and threads", 4);
    }
}
