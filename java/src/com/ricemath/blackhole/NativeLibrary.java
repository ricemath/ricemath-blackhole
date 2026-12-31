package com.ricemath.blackhole;

import java.io.IOException;
import java.io.InputStream;
import java.lang.foreign.Arena;
import java.lang.foreign.SymbolLookup;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.Locale;

/** Resolves an explicit library or extracts the native resource from the jar. */
@SuppressWarnings("restricted")
final class NativeLibrary {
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
