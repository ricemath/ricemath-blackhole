package com.ricemath.blackhole;

import java.io.IOException;
import java.lang.foreign.Arena;
import java.lang.foreign.MemoryLayout;
import java.lang.foreign.MemorySegment;
import java.lang.foreign.ValueLayout;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

/**
 * The constants of the papers that the functions use, with their standard deviations. The parser is the one of
 * the C library.
 */
public final class Settings {
    /** The prefix of the environment variables that set a value. */
    public static final String ENV_PREFIX = "RICEMATH_BLACKHOLE_";
    private static final MemoryLayout A = ValueLayout.ADDRESS;
    private static final MemoryLayout L = ValueLayout.JAVA_LONG;
    private static final long SIZE = size("rm_blackhole_settings_size");
    private static final long ALIGN = size("rm_blackhole_settings_align");
    private static volatile Settings current;
    private final MemorySegment segment;

    private Settings() {
        segment = Arena.ofAuto().allocate(SIZE, ALIGN);
    }

    private static long size(String name) {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment out = arena.allocate(8);
            Native.handle(name, A).invokeWithArguments(out);
            return out.get(ValueLayout.JAVA_LONG, 0);
        } catch (Throwable t) {
            throw new IllegalStateException(t);
        }
    }

    /**
     * Calls a C function whose last argument is the detail block.
     *
     * @param name the C name without the prefix
     * @param layouts the layouts of the arguments before the detail block
     * @param args the arguments, then a free slot for the detail block is added
     * @return the result of the call
     */
    private static Object call(String name, MemoryLayout[] layouts, Object... args) {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment detail = arena.allocate(Native.DETAIL_SIZE);
            MemoryLayout[] all = java.util.Arrays.copyOf(layouts, layouts.length + 1);
            all[layouts.length] = A;
            Object[] full = java.util.Arrays.copyOf(args, args.length + 1);
            full[args.length] = detail;
            int status = (Integer) Native.handle("rm_blackhole_settings_" + name, all).invokeWithArguments(full);
            Native.check(status, detail);
            return status;
        } catch (RuntimeException | Error e) {
            throw e;
        } catch (Throwable t) {
            throw new IllegalStateException(t);
        }
    }

    MemorySegment segment() {
        return segment;
    }

    /**
     * Makes the settings with the default values of the library.
     *
     * @return new settings
     */
    public static Settings defaults() {
        Settings s = new Settings();
        call("default", new MemoryLayout[] {A}, s.segment);
        return s;
    }

    /**
     * Reads the settings of a file in the format of the C library (the section blackhole).
     *
     * @param path the file
     * @return the defaults with the file applied
     */
    public static Settings fromFile(Path path) {
        Settings s = defaults();
        s.applyFile(path);
        return s;
    }

    /**
     * Reads the variables RICEMATH_BLACKHOLE_* of a map (use System.getenv() for the process).
     *
     * @param environment the variables
     * @return the defaults with the variables applied
     */
    public static Settings fromEnv(Map<String, String> environment) {
        Settings s = defaults();
        s.applyEnv(environment);
        return s;
    }

    /**
     * The settings that a call without a settings argument uses: the defaults, then the file that the variable
     * RICEMATH_CONFIG names, then the variables RICEMATH_BLACKHOLE_*.
     *
     * @return the default settings of the process
     */
    public static Settings getDefault() {
        Settings s = current;
        if (s == null) {
            synchronized (Settings.class) {
                s = current;
                if (s == null) {
                    s = defaults();
                    String file = System.getenv("RICEMATH_CONFIG");
                    if (file != null && !file.isEmpty()) {
                        s.applyFile(Path.of(file));
                    }
                    s.applyEnv(System.getenv());
                    current = s;
                }
            }
        }
        return s;
    }

    /**
     * Sets the default settings of the process.
     *
     * @param settings the new default settings; a copy is kept
     */
    public static void setDefault(Settings settings) {
        current = settings.copy();
    }

    /**
     * Makes a copy.
     *
     * @return new settings with the same values
     */
    public Settings copy() {
        Settings s = new Settings();
        MemorySegment.copy(segment, 0, s.segment, 0, SIZE);
        return s;
    }

    /**
     * Applies the text of a file.
     *
     * @param path the file
     * @return the number of values that the text set
     */
    public int applyFile(Path path) {
        try {
            return applyYaml(Files.readString(path, StandardCharsets.UTF_8));
        } catch (IOException e) {
            throw new BlackholeException("BadArgument", path.toString(), "cannot read the file: " + e.getMessage(), 3, 0);
        }
    }

    /**
     * Applies config text (YAML).
     *
     * @param text the text
     * @return the number of values that the text set
     */
    public int applyYaml(String text) {
        return applyText("apply_yaml", text);
    }

    /**
     * Applies the text of a .env file (lines NAME=value).
     *
     * @param text the text
     * @return the number of values that the text set
     */
    public int applyEnvText(String text) {
        return applyText("apply_env_text", text);
    }

    private int applyText(String fn, String text) {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment applied = arena.allocate(8);
            call(fn, new MemoryLayout[] {A, A, L, A}, segment, Native.text(arena, text), Native.length(text), applied);
            return (int) applied.get(ValueLayout.JAVA_LONG, 0);
        }
    }

    /**
     * Applies the variables RICEMATH_BLACKHOLE_* of a map. A value comes before its _SD, a set before its
     * coefficients. When one variable is wrong, nothing is changed.
     *
     * @param environment the variables
     * @return the number of variables that were used
     */
    public int applyEnv(Map<String, String> environment) {
        List<String> names = new ArrayList<>();
        for (String n : environment.keySet()) {
            if (n.startsWith(ENV_PREFIX) && !n.equals("RICEMATH_BLACKHOLE_LIB")) {
                names.add(n);
            }
        }
        names.sort(Comparator.<String, Boolean>comparing(n -> n.endsWith("_SD"))
            .thenComparing(n -> n.contains("__")).thenComparing(n -> n));
        Settings trial = copy();
        int used = 0;
        for (String name : names) {
            String value = environment.get(name);
            try (Arena arena = Arena.ofConfined()) {
                MemorySegment flag = arena.allocate(4);
                try {
                    call("apply_env_var", new MemoryLayout[] {A, A, L, A, L, A}, trial.segment, Native.text(arena, name),
                        Native.length(name), Native.text(arena, value), Native.length(value), flag);
                } catch (BlackholeException e) {
                    throw new BlackholeException(e.kind(), name, e.reason(), e.status(), 0);
                }
                used += flag.get(ValueLayout.JAVA_INT, 0);
            }
        }
        MemorySegment.copy(trial.segment, 0, segment, 0, SIZE);
        return used;
    }

    /**
     * Reads one value.
     *
     * @param key the key, for example constants.gravitational_constant
     * @return the value and its standard deviation
     */
    public Measured get(String key) {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment out = arena.allocate(16);
            call("get", new MemoryLayout[] {A, A, L, A}, segment, Native.text(arena, key), Native.length(key), out);
            return new Measured(out.get(ValueLayout.JAVA_DOUBLE, 0), out.get(ValueLayout.JAVA_DOUBLE, 8));
        }
    }

    /**
     * Sets one value.
     *
     * @param key the key
     * @param value the value
     * @param stdDev the standard deviation
     */
    public void set(String key, double value, double stdDev) {
        try (Arena arena = Arena.ofConfined()) {
            call("set", new MemoryLayout[] {A, A, L, ValueLayout.JAVA_DOUBLE, ValueLayout.JAVA_DOUBLE}, segment,
                Native.text(arena, key), Native.length(key), value, stdDev);
        }
    }

    /**
     * Sets one value to an exact fraction of two integers.
     *
     * @param key the key
     * @param numerator the numerator
     * @param denominator the denominator
     */
    public void setFraction(String key, long numerator, long denominator) {
        try (Arena arena = Arena.ofConfined()) {
            call("set_fraction", new MemoryLayout[] {A, A, L, L, L}, segment, Native.text(arena, key),
                Native.length(key), numerator, denominator);
        }
    }

    /**
     * Checks that each value is finite and in its range.
     *
     * @throws BlackholeException when a value is out of range
     */
    public void validate() {
        call("validate", new MemoryLayout[] {A}, segment);
    }

    /**
     * Chooses a calibration set for a group of constants.
     *
     * @param key the key of the group
     * @param setKey the key of the set
     */
    public void setNamed(String key, String setKey) {
        try (Arena arena = Arena.ofConfined()) {
            call("set_named", new MemoryLayout[] {A, A, L, A, L}, segment, Native.text(arena, key),
                Native.length(key), Native.text(arena, setKey), Native.length(setKey));
        }
    }

    /**
     * Writes the settings as YAML text that applyYaml reads back.
     *
     * @return the text
     */
    public String yaml() {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment needed = arena.allocate(8);
            long cap = 8192;
            while (true) {
                MemorySegment buf = arena.allocate(cap);
                try {
                    call("yaml", new MemoryLayout[] {A, A, L, A}, segment, buf, cap, needed);
                    return Native.read(buf, needed.get(ValueLayout.JAVA_LONG, 0));
                } catch (BlackholeException e) {
                    if (e.status() != 4) {
                        throw e;
                    }
                    cap = Math.max(needed.get(ValueLayout.JAVA_LONG, 0), cap * 2);
                }
            }
        }
    }

    /**
     * A number that is the same for the same values.
     *
     * @return the fingerprint
     */
    public long fingerprint() {
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment out = arena.allocate(8);
            call("fingerprint", new MemoryLayout[] {A, A}, segment, out);
            return out.get(ValueLayout.JAVA_LONG, 0);
        }
    }

    /**
     * Describes each key: the value, the standard deviation, the unit, the citation and the source of the value
     * (default, or changed from the default).
     *
     * @return one line for each key
     */
    public String describe() {
        Settings base = defaults();
        StringBuilder text = new StringBuilder();
        try (Arena arena = Arena.ofConfined()) {
            MemorySegment count = arena.allocate(8);
            call("info_count", new MemoryLayout[] {A}, count);
            for (long i = 0; i < count.get(ValueLayout.JAVA_LONG, 0); i++) {
                MemorySegment info = arena.allocate(88);
                call("info", new MemoryLayout[] {L, A}, i, info);
                String key = Native.read(info.get(ValueLayout.ADDRESS, 0), info.get(ValueLayout.JAVA_LONG, 8));
                String unit = Native.read(info.get(ValueLayout.ADDRESS, 16), info.get(ValueLayout.JAVA_LONG, 24));
                String cite = Native.read(info.get(ValueLayout.ADDRESS, 32), info.get(ValueLayout.JAVA_LONG, 40));
                text.append(key);
                try {
                    Measured m = get(key);
                    boolean same = m.equals(base.get(key));
                    text.append(" = ").append(m.value()).append(" +- ").append(m.stdDev()).append(" [").append(unit)
                        .append("] cite: ").append(cite).append("; source: ").append(same ? "default" : "changed");
                } catch (BlackholeException e) {
                    text.append(" (a group) cite: ").append(cite);
                }
                text.append('\n');
            }
        }
        return text.toString();
    }
}
