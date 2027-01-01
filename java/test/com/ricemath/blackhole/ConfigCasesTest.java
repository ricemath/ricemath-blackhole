package com.ricemath.blackhole;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

/** Replays spec/config_cases.tsv, and tests the settings calls. */
public final class ConfigCasesTest {
    private ConfigCasesTest() {
    }

    private static String unescape(String text) {
        return text.replace("\\n", "\n").replace("\\r", "\r").replace("\\t", "\t");
    }

    private static void checks(Settings s, String checks, String id) {
        if (checks.isEmpty()) {
            return;
        }
        for (String pair : checks.split(";")) {
            String[] kv = pair.split("=", 2);
            String[] vs = kv[1].split(" ");
            Measured m = s.get(kv[0]);
            Check.require(m.value() == Double.parseDouble(vs[0]) && m.stdDev() == Double.parseDouble(vs[1]),
                id + ": " + kv[0] + " is " + m);
        }
    }

    /**
     * Runs the test.
     *
     * @param args not used
     * @throws Exception when a check fails
     */
    public static void main(String[] args) throws Exception {
        int count = 0;
        for (String line : Files.readAllLines(Check.root().resolve("spec/config_cases.tsv"))) {
            if (line.startsWith("#") || line.isBlank()) {
                continue;
            }
            String[] c = line.split("\t", -1);
            String text = unescape(c[2]);
            Settings s = Settings.defaults();
            String[] expect = c[3].split(" ");
            if (expect[0].equals("ok")) {
                int n = c[1].equals("yaml") ? s.applyYaml(text) : s.applyEnvText(text);
                Check.require(n == Integer.parseInt(expect[1]), c[0] + ": applied " + n);
            } else {
                try {
                    if (c[1].equals("yaml")) {
                        s.applyYaml(text);
                    } else {
                        s.applyEnvText(text);
                    }
                    Check.require(false, c[0] + ": no error");
                } catch (BlackholeException e) {
                    Check.require(e.kind().equals(expect[1]) && e.line() == Integer.parseInt(expect[2]),
                        c[0] + ": " + e.kind() + " line " + e.line());
                }
            }
            checks(s, c.length > 4 ? c[4] : "", c[0]);
            count++;
        }
        Check.require(count > 20, "too few cases: " + count);
        // The calls of the page: defaults, file, variables, default settings, YAML, describe.
        Settings d = Settings.defaults();
        Check.require(d.applyEnv(Map.of("RICEMATH_BLACKHOLE_LIB", "native-library-path")) == 0,
            "the library path is not a settings key");
        Check.require(Settings.fromEnv(Map.of("RICEMATH_BLACKHOLE_LIB", "native-library-path")).fingerprint()
            == d.fingerprint(), "the library path leaves settings unchanged");
        Settings fromEnv = Settings.fromEnv(Map.of("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT", "3e8"));
        Check.require(fromEnv.get("constants.speed_of_light").value() == 3e8, "fromEnv");
        Path file = Files.createTempFile("settings", ".yaml");
        Files.writeString(file, "blackhole:\n  constants.speed_of_light: 3e8\n");
        Check.require(Settings.fromFile(file).get("constants.speed_of_light").value() == 3e8, "fromFile");
        Files.delete(file);
        Settings back = Settings.defaults();
        back.applyYaml(fromEnv.yaml());
        Check.require(back.fingerprint() == fromEnv.yaml().length() * 0 + fromEnv.fingerprint(), "yaml round trip");
        Check.require(d.fingerprint() != fromEnv.fingerprint(), "fingerprint");
        double before = Blackhole.kerr_gravitational_radius(1.0);
        Settings.setDefault(fromEnv);
        double after = Blackhole.kerr_gravitational_radius(1.0);
        Check.require(before != after && after == Blackhole.kerr_gravitational_radius(fromEnv, 1.0), "set default");
        Check.require(d.describe().contains("eddington_rate_efficiency = 0.1 +- 0.0"), "describe: " + d.describe().lines().limit(4).toList());
        Settings frac = Settings.defaults();
        frac.setFraction("bound_debris_fraction", 1, 4);
        Check.require(frac.get("bound_debris_fraction").value() == 0.25, "setFraction");
        frac.validate();
        try {
            frac.set("bound_debris_fraction", 2.0, 0.0);
            frac.validate();
            Check.require(false, "validate accepted 2.0");
        } catch (BlackholeException e) {
            Check.require(e.status() != 0, "validate status");
        }
        Check.finish("config", count);
    }
}
