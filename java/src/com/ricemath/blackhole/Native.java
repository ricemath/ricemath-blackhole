package com.ricemath.blackhole;

import java.io.IOException;
import java.io.InputStream;
import java.lang.foreign.Arena;
import java.lang.foreign.FunctionDescriptor;
import java.lang.foreign.Linker;
import java.lang.foreign.MemoryLayout;
import java.lang.foreign.MemorySegment;
import java.lang.foreign.SymbolLookup;
import java.lang.foreign.ValueLayout;
import java.lang.invoke.MethodHandle;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;

/** The calls into the C library (Foreign Function and Memory API). */
@SuppressWarnings("restricted")
final class Native {
    static final MemoryLayout MEASURED = MemoryLayout.structLayout(ValueLayout.JAVA_DOUBLE, ValueLayout.JAVA_DOUBLE);
    static final long DETAIL_SIZE = 48;
    static final long UNCERTAIN_SIZE = 40;
    private static final Linker LINKER = Linker.nativeLinker();
    private static final SymbolLookup LOOKUP = open();
    private static final ConcurrentHashMap<String, MethodHandle> HANDLES = new ConcurrentHashMap<>();

    private Native() {
    }

    /** Resolves an explicit library or extracts the native resource from the jar. */
    static final class NativeLibrary {
        private NativeLibrary() {
        }

        static String platform(String osName, String archName) {
            String os = osName.toLowerCase(Locale.ROOT);
            os = os.startsWith("windows") ? "windows" : os.startsWith("mac") || os.equals("darwin")
                ? "macos" : os.equals("linux") ? "linux" : os.replaceAll("[^a-z0-9_-]", "_");
            String arch = archName.toLowerCase(Locale.ROOT);
            arch = switch (arch) {
                case "amd64", "x86_64" -> "x86_64";
                case "arm64", "aarch64" -> "aarch64";
                default -> arch.replaceAll("[^a-z0-9_-]", "_");
            };
            return os + "-" + arch;
        }

        static String resource(String platform) {
            String file = platform.startsWith("windows-") ? "ricemath_blackhole_capi.dll"
                : platform.startsWith("macos-") ? "libricemath_blackhole_capi.dylib"
                : "libricemath_blackhole_capi.so";
            return "/native/" + platform + "/" + file;
        }

        static SymbolLookup open() {
            String path = System.getProperty("ricemath.blackhole.lib");
            if (path == null || path.isEmpty()) {
                path = System.getenv("RICEMATH_BLACKHOLE_LIB");
            }
            if (path != null && !path.isEmpty()) {
                return SymbolLookup.libraryLookup(Path.of(path), Arena.global());
            }
            String platform = platform(System.getProperty("os.name"), System.getProperty("os.arch"));
            String resource = resource(platform);
            Path directory = null;
            Path library = null;
            try (InputStream input = NativeLibrary.class.getResourceAsStream(resource)) {
                if (input == null) {
                    throw new IllegalStateException("No bundled native library for " + platform
                        + "; set -Dricemath.blackhole.lib to a native library path");
                }
                directory = Files.getFileStore(Path.of(System.getProperty("java.io.tmpdir")))
                    .supportsFileAttributeView("posix")
                    ? Files.createTempDirectory("ricemath-blackhole-", PosixFilePermissions.asFileAttribute(
                        PosixFilePermissions.fromString("rwx------")))
                    : Files.createTempDirectory("ricemath-blackhole-");
                library = directory.resolve(Path.of(resource).getFileName());
                Files.copy(input, library);
                Arena arena = Arena.ofShared();
                try {
                    SymbolLookup lookup = SymbolLookup.libraryLookup(library, arena);
                    Path extracted = library;
                    Path folder = directory;
                    Runtime.getRuntime().addShutdownHook(new Thread(() -> {
                        // Unload before deletion, including on Windows where loaded DLLs are locked.
                        arena.close();
                        try {
                            Files.deleteIfExists(extracted);
                            Files.deleteIfExists(folder);
                        } catch (IOException ignored) {
                            // Cleanup is best effort if the filesystem changes during shutdown.
                        }
                    }, "ricemath-blackhole-cleanup"));
                    return lookup;
                } catch (RuntimeException | Error error) {
                    arena.close();
                    throw error;
                }
            } catch (IOException | RuntimeException | Error error) {
                try {
                    if (library != null) {
                        Files.deleteIfExists(library);
                    }
                    if (directory != null) {
                        Files.deleteIfExists(directory);
                    }
                } catch (IOException cleanupError) {
                    error.addSuppressed(cleanupError);
                }
                throw new IllegalStateException("Cannot load native library for " + platform
                    + "; set -Dricemath.blackhole.lib to a native library path", error);
            }
        }
    }

    private static SymbolLookup open() {
        return NativeLibrary.open();
    }

    /**
     * The handle of a C function.
     *
     * @param name the full C name
     * @param layouts the layouts of the arguments
     * @return the handle
     */
    static MethodHandle handle(String name, MemoryLayout... layouts) {
        return HANDLES.computeIfAbsent(name, n -> LINKER.downcallHandle(
            LOOKUP.find(n).orElseThrow(() -> new IllegalStateException("missing C function " + n)),
            FunctionDescriptor.of(ValueLayout.JAVA_INT, layouts)));
    }

    static MemorySegment text(Arena arena, String value) {
        return arena.allocateFrom(ValueLayout.JAVA_BYTE, value.getBytes(StandardCharsets.UTF_8));
    }

    static long length(String value) {
        return value.getBytes(StandardCharsets.UTF_8).length;
    }

    static String read(MemorySegment pointer, long len) {
        if (pointer.equals(MemorySegment.NULL) || len == 0) {
            return "";
        }
        byte[] bytes = pointer.reinterpret(len).toArray(ValueLayout.JAVA_BYTE);
        return new String(bytes, StandardCharsets.UTF_8);
    }

    /**
     * Raises the error of a status.
     *
     * @param status the status of a call
     * @param detail the detail block of the call
     */
    static void check(int status, MemorySegment detail) {
        if (status == 0) {
            return;
        }
        String argument = read(detail.get(ValueLayout.ADDRESS, 8), detail.get(ValueLayout.JAVA_LONG, 16));
        String reason = read(detail.get(ValueLayout.ADDRESS, 24), detail.get(ValueLayout.JAVA_LONG, 32));
        throw new BlackholeException(Kinds.name(status), argument, reason, status, detail.get(ValueLayout.JAVA_INT, 40));
    }

    private static Object invoke(MethodHandle h, List<Object> args) {
        try {
            return h.invokeWithArguments(args);
        } catch (RuntimeException | Error e) {
            throw e;
        } catch (Throwable t) {
            throw new IllegalStateException(t);
        }
    }

    private static int status(Object value) {
        return (Integer) value;
    }

    /** The prefix of a call: the settings pointer and the mode key. */
    private static void prefix(Arena arena, boolean hasSettings, Settings settings, String mode,
                               List<Object> args, List<MemoryLayout> layouts) {
        if (hasSettings) {
            args.add((settings == null ? Settings.getDefault() : settings).segment());
            layouts.add(ValueLayout.ADDRESS);
        }
        if (mode != null) {
            args.add(text(arena, mode));
            args.add(length(mode));
            layouts.add(ValueLayout.ADDRESS);
            layouts.add(ValueLayout.JAVA_LONG);
        }
    }

    static double plain(String name, boolean hasSettings, Settings settings, String mode, double[] values) {
        try (Arena arena = Arena.ofConfined()) {
            List<Object> args = new ArrayList<>();
            List<MemoryLayout> layouts = new ArrayList<>();
            prefix(arena, hasSettings, settings, mode, args, layouts);
            for (double v : values) {
                args.add(v);
                layouts.add(ValueLayout.JAVA_DOUBLE);
            }
            MemorySegment out = arena.allocate(8);
            MemorySegment detail = arena.allocate(DETAIL_SIZE);
            args.add(out);
            args.add(detail);
            layouts.add(ValueLayout.ADDRESS);
            layouts.add(ValueLayout.ADDRESS);
            String c = "rm_blackhole_" + name + (hasSettings ? "_with" : "");
            check(status(invoke(handle(c, layouts.toArray(new MemoryLayout[0])), args)), detail);
            return out.get(ValueLayout.JAVA_DOUBLE, 0);
        }
    }

    private static Uncertain result(MemorySegment out, double[] gradient) {
        int kind = out.get(ValueLayout.JAVA_INT, 16);
        Warning warning = null;
        if (kind != 0) {
            warning = new Warning(kind == 1 ? "NearLimit" : "OutsideCalibration",
                read(out.get(ValueLayout.ADDRESS, 24), out.get(ValueLayout.JAVA_LONG, 32)));
        }
        return new Uncertain(out.get(ValueLayout.JAVA_DOUBLE, 0), out.get(ValueLayout.JAVA_DOUBLE, 8), warning, gradient);
    }

    static Uncertain uncertain(String name, boolean hasSettings, Settings settings, String mode, Measured[] values) {
        try (Arena arena = Arena.ofConfined()) {
            List<Object> args = new ArrayList<>();
            List<MemoryLayout> layouts = new ArrayList<>();
            prefix(arena, hasSettings, settings, mode, args, layouts);
            for (Measured m : values) {
                MemorySegment s = arena.allocate(16);
                s.set(ValueLayout.JAVA_DOUBLE, 0, m.value());
                s.set(ValueLayout.JAVA_DOUBLE, 8, m.stdDev());
                args.add(s);
                layouts.add(MEASURED);
            }
            MemorySegment out = arena.allocate(UNCERTAIN_SIZE);
            MemorySegment detail = arena.allocate(DETAIL_SIZE);
            args.add(out);
            args.add(detail);
            layouts.add(ValueLayout.ADDRESS);
            layouts.add(ValueLayout.ADDRESS);
            check(status(invoke(handle("rm_blackhole_" + name + "_u", layouts.toArray(new MemoryLayout[0])), args)),
                detail);
            return result(out, null);
        }
    }

    static Uncertain propagate(String name, boolean hasSettings, Settings settings, String mode, double[] values,
                               double[] stdDevs, double[][] correlation) {
        int n = values.length;
        if (stdDevs.length != n) {
            throw new BlackholeException("BadArgument", "stdDevs", "length differs from values", 3, 0);
        }
        try (Arena arena = Arena.ofConfined()) {
            List<Object> args = new ArrayList<>();
            List<MemoryLayout> layouts = new ArrayList<>();
            prefix(arena, hasSettings, settings, mode, args, layouts);
            args.add(arena.allocateFrom(ValueLayout.JAVA_DOUBLE, values));
            args.add(arena.allocateFrom(ValueLayout.JAVA_DOUBLE, stdDevs));
            if (correlation == null) {
                args.add(MemorySegment.NULL);
            } else {
                double[] flat = new double[n * n];
                if (correlation.length != n) {
                    throw new BlackholeException("BadArgument", "correlation", "must be an n by n matrix", 3, 0);
                }
                for (int i = 0; i < n; i++) {
                    if (correlation[i].length != n) {
                        throw new BlackholeException("BadArgument", "correlation", "must be an n by n matrix", 3, 0);
                    }
                    System.arraycopy(correlation[i], 0, flat, i * n, n);
                }
                args.add(arena.allocateFrom(ValueLayout.JAVA_DOUBLE, flat));
            }
            MemorySegment gradient = arena.allocate(8L * Math.max(n, 1));
            MemorySegment out = arena.allocate(UNCERTAIN_SIZE);
            MemorySegment detail = arena.allocate(DETAIL_SIZE);
            args.add(gradient);
            args.add(out);
            args.add(detail);
            for (int i = 0; i < 6; i++) {
                layouts.add(ValueLayout.ADDRESS);
            }
            check(status(invoke(handle("rm_blackhole_" + name + "_propagate",
                layouts.toArray(new MemoryLayout[0])), args)), detail);
            return result(out, gradient.toArray(ValueLayout.JAVA_DOUBLE));
        }
    }
}
