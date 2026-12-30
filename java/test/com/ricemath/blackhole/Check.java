package com.ricemath.blackhole;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Helpers of the test programs. A failed check throws, so the program ends with a status that is not 0. */
final class Check {
    private Check() {
    }

    static Path root() {
        return Path.of(System.getProperty("repo.root", "."));
    }

    static void require(boolean ok, String message) {
        if (!ok) {
            throw new AssertionError(message);
        }
    }

    static void finish(String name, int count) {
        System.out.println(name + ": passed (" + count + " checks)");
    }

    /** The plain functions of the header, with the C names without the prefix and the _with suffix. */
    static List<String> headerNames(Path header) throws java.io.IOException {
        Matcher m = Pattern.compile("^int32_t rm_blackhole_(\\w+)\\(", Pattern.MULTILINE).matcher(Files.readString(header));
        List<String> names = new ArrayList<>();
        while (m.find()) {
            String n = m.group(1);
            if (n.startsWith("settings_") || n.startsWith("batch_")) {
                continue;
            }
            if (n.endsWith("_with")) {
                n = n.substring(0, n.length() - 5);
            }
            if (!names.contains(n)) {
                names.add(n);
            }
        }
        return names;
    }

    /** The plain method of a function: optional String mode key, then only doubles. */
    static Method plain(String name) {
        for (Method m : Blackhole.class.getMethods()) {
            if (!m.getName().equals(name)) {
                continue;
            }
            Class<?>[] t = m.getParameterTypes();
            int from = t.length > 0 && t[0] == String.class ? 1 : 0;
            boolean doubles = true;
            for (int i = from; i < t.length; i++) {
                doubles &= t[i] == double.class;
            }
            if (doubles && (t.length == 0 || t[0] != Settings.class)) {
                return m;
            }
        }
        return null;
    }

    static Object call(Method m, String mode, double[] args) throws Throwable {
        List<Object> list = new ArrayList<>();
        if (m.getParameterTypes().length > 0 && m.getParameterTypes()[0] == String.class) {
            list.add(mode);
        }
        for (double a : args) {
            list.add(a);
        }
        try {
            return m.invoke(null, list.toArray());
        } catch (InvocationTargetException e) {
            throw e.getCause();
        }
    }
}
