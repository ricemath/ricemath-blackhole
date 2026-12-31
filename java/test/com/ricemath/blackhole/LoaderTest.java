package com.ricemath.blackhole;

import com.ricemath.blackhole.Native.NativeLibrary;

/** Checks platform aliases and diagnostics without substituting numeric fixtures. */
public final class LoaderTest {
    private LoaderTest() {
    }

    /**
     * Runs platform mapping, explicit-path precedence and missing-resource checks.
     *
     * @param args not used
     */
    public static void main(String[] args) {
        Check.require(NativeLibrary.platform("Linux", "amd64").equals("linux-x86_64"), "Linux alias");
        Check.require(NativeLibrary.platform("Mac OS X", "arm64").equals("macos-aarch64"), "Mac alias");
        Check.require(NativeLibrary.platform("Windows 11", "amd64").equals("windows-x86_64"), "Windows alias");
        Check.require(NativeLibrary.resource("windows-aarch64").endsWith("/ricemath_blackhole_capi.dll"), "DLL name");
        Check.require(NativeLibrary.resource("macos-x86_64").endsWith(".dylib"), "dylib name");
        String os = System.getProperty("os.name");
        String arch = System.getProperty("os.arch");
        String property = System.getProperty("ricemath.blackhole.lib");
        try {
            System.setProperty("os.name", "Unsupported");
            System.setProperty("os.arch", "unknown");
            System.clearProperty("ricemath.blackhole.lib");
            try {
                NativeLibrary.open();
                throw new AssertionError("missing platform loaded");
            } catch (IllegalStateException e) {
                Check.require(e.getMessage().contains("unsupported-unknown"), "platform diagnostic");
                Check.require(e.getMessage().contains("ricemath.blackhole.lib"), "override diagnostic");
            }
            System.setProperty("ricemath.blackhole.lib", "missing-explicit-library");
            try {
                NativeLibrary.open();
                throw new AssertionError("missing explicit path loaded");
            } catch (IllegalArgumentException e) {
                Check.require(e.getMessage().contains("missing-explicit-library"), "property precedes resource lookup");
            }
        } finally {
            System.setProperty("os.name", os);
            System.setProperty("os.arch", arch);
            if (property == null) {
                System.clearProperty("ricemath.blackhole.lib");
            } else {
                System.setProperty("ricemath.blackhole.lib", property);
            }
        }
        Check.finish("loader", 9);
    }
}
