package com.ricemath.blackhole;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/** Reads the names from the C header and checks that java/ has each one, or that java/README.md names it. */
public final class CoverageTest {
    private CoverageTest() {
    }

    /**
     * The functions of the header that java/ misses.
     *
     * @param header the C header
     * @param javaDir the java/ folder
     * @return the names that are neither a method nor named in the page with a reason
     * @throws IOException when a file cannot be read
     */
    static List<String> missing(Path header, Path javaDir) throws IOException {
        List<String> names = Check.headerNames(header);
        Check.require(!names.isEmpty(), "no function found in the header");
        StringBuilder source = new StringBuilder();
        try (Stream<Path> files = Files.walk(javaDir)) {
            for (Path f : files.filter(p -> p.toString().endsWith(".java") && !p.toString().contains("/test/")).toList()) {
                source.append(Files.readString(f));
            }
        }
        String page = Files.exists(javaDir.resolve("README.md")) ? Files.readString(javaDir.resolve("README.md")) : "";
        List<String> out = new ArrayList<>();
        for (String name : names) {
            boolean has = Pattern.compile("public static \\S+ " + Pattern.quote(name) + "\\(").matcher(source).find();
            boolean named = Pattern.compile("(?m)^Not provided: `" + Pattern.quote(name) + "`: (?!not written yet)\\S.*$")
                .matcher(page).find();
            if (!has && !named) {
                out.add(name);
            }
        }
        return out;
    }

    private static void copy(Path from, Path to) throws IOException {
        try (Stream<Path> files = Files.walk(from)) {
            for (Path f : files.toList()) {
                Path target = to.resolve(from.relativize(f).toString());
                if (Files.isDirectory(f)) {
                    Files.createDirectories(target);
                } else {
                    Files.copy(f, target);
                }
            }
        }
    }

    /**
     * Runs the test.
     *
     * @param args not used
     * @throws Exception when a check fails
     */
    public static void main(String[] args) throws Exception {
        Path header = Check.root().resolve("capi/include/ricemath_blackhole.h");
        Path java = Check.root().resolve("java");
        List<String> gone = missing(header, java);
        Check.require(gone.isEmpty(), "java/ misses: " + gone);
        int total = Check.headerNames(header).size();
        Path copy = Files.createTempDirectory("javacopy");
        try {
            copy(java, copy);
            Path file = copy.resolve("generated/com/ricemath/blackhole/Blackhole.java");
            String victim = "kerr_isco_radius_rg_propagate";
            Files.writeString(file, Files.readString(file).replace(" " + victim + "(", " other_" + victim + "("));
            List<String> now = missing(header, copy);
            Check.require(now.equals(List.of(victim)), "the copy without " + victim + " reports " + now);
        } finally {
            try (Stream<Path> files = Files.walk(copy)) {
                for (Path f : files.sorted(Comparator.reverseOrder()).toList()) {
                    Files.delete(f);
                }
            }
        }
        Check.finish("coverage", total);
    }
}
