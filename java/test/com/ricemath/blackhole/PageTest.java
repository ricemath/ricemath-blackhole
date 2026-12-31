package com.ricemath.blackhole;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Compiles and runs the example of java/README.md and compares the output with the output on the page. */
public final class PageTest {
    private PageTest() {
    }

    /**
     * Runs the test.
     *
     * @param args the folder of the compiled classes
     * @throws Exception when a check fails
     */
    public static void main(String[] args) throws Exception {
        String page = Files.readString(Check.root().resolve("java/README.md"));
        Check.require(page.startsWith("<!-- user-page -->"), "the mark of the page");
        Matcher code = Pattern.compile("```java\n(.*?)```", Pattern.DOTALL).matcher(page);
        Matcher output = Pattern.compile("```text\n(.*?)```", Pattern.DOTALL).matcher(page);
        Check.require(code.find() && output.find(), "the page has no example");
        Path dir = Files.createTempDirectory("page");
        Files.writeString(dir.resolve("Example.java"), code.group(1));
        String javaBin = Path.of(System.getProperty("java.home"), "bin", "java").toString();
        String javac = Path.of(System.getProperty("java.home"), "bin", "javac").toString();
        String classes = System.getProperty("java.class.path");
        Process compile = new ProcessBuilder(javac, "--release", "22", "-cp", classes, "-d", dir.toString(),
            dir.resolve("Example.java").toString()).inheritIO().start();
        Check.require(compile.waitFor() == 0, "the example does not compile");
        java.util.List<String> command = new java.util.ArrayList<>();
        command.add(javaBin);
        command.add("--enable-native-access=ALL-UNNAMED");
        String library = System.getProperty("ricemath.blackhole.lib");
        if (library != null) {
            command.add("-Dricemath.blackhole.lib=" + library);
        }
        command.addAll(java.util.List.of("-cp", classes + java.io.File.pathSeparator + dir, "Example"));
        Process run = new ProcessBuilder(command).redirectErrorStream(true).start();
        String got = new String(run.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
        Check.require(run.waitFor() == 0, "the example fails: " + got);
        Check.require(got.equals(output.group(1)), "the output differs from the page:\n" + got);
        Check.finish("page example", 1);
    }
}
