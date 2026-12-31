package com.ricemath.blackhole;

import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;

/** Replays tests/data/*.tsv (the reference data of the other languages) at the tolerance of the other languages. */
public final class ReplayTest {
    private ReplayTest() {
    }

    /**
     * Runs the test.
     *
     * @param args not used
     * @throws Throwable when a check fails
     */
    public static void main(String[] args) throws Throwable {
        int count = 0;
        java.util.Map<String, Method> shorts = new java.util.HashMap<>();
        for (Method f : Blackhole.class.getMethods()) {
            Method plain = Check.plain(f.getName());
            if (plain != null && !f.getName().endsWith("_u") && !f.getName().endsWith("_propagate")) {
                shorts.put(f.getName().substring(f.getName().indexOf('_') + 1), plain);
            }
        }
        try (var files = Files.list(Check.root().resolve("tests/data"))) {
            for (Path file : files.sorted().toList()) {
                if (file.getFileName().toString().equals("plain_api.tsv")) {
                    continue; // the pins of tests/plain_api.rs
                }
                for (String line : Files.readAllLines(file)) {
                    String[] cells = line.split("\t", -1);
                    if (cells[0].equals("function") || cells[0].startsWith("check_")) {
                        continue;
                    }
                    String key = cells[0];
                    String mode = key.contains(":") ? key.substring(key.indexOf(':') + 1) : null;
                    Method m = shorts.get(mode == null ? key : key.substring(0, key.indexOf(':')));
                    if (m == null) {
                        continue;
                    }
                    int n = m.getParameterCount() - (mode == null ? 0 : 1);
                    if (cells.length <= n + 1 || cells[n + 1].isEmpty()) {
                        continue;
                    }
                    double[] in = new double[n];
                    for (int i = 0; i < n; i++) {
                        in[i] = Double.parseDouble(cells[i + 1]);
                    }
                    double got = (Double) Check.call(m, mode, in);
                    double reference = Double.parseDouble(cells[n + 1]);
                    if (Double.isFinite(reference)) {
                        Check.require(Math.abs(got - reference) <= 1e-6 * Math.max(Math.abs(reference), 1.0),
                            key + " " + java.util.Arrays.toString(in) + ": got " + got + ", reference " + reference);
                    }
                    count++;
                }
            }
        }
        Check.require(count > 500, "too few reference rows replayed: " + count);
        Check.finish("replay", count);
    }
}
