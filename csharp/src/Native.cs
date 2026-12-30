using System.Reflection;
using System.Runtime.InteropServices;

namespace Ricemath.Blackhole;

internal static unsafe partial class Native
{
    internal const string EnvLibrary = "RMB_CAPI_LIBRARY";

    static Native()
    {
        // The variable RMB_CAPI_LIBRARY names the file of the C library; else the system finds it by name.
        NativeLibrary.SetDllImportResolver(typeof(Native).Assembly, Resolve);
    }

    private static IntPtr Resolve(string name, Assembly assembly, DllImportSearchPath? path)
    {
        string? file = Environment.GetEnvironmentVariable(EnvLibrary);
        if (name == Lib && !string.IsNullOrEmpty(file))
        {
            return NativeLibrary.Load(file);
        }

        return IntPtr.Zero;
    }

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_size(nuint* output);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_align(nuint* output);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_default(void* settings, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_get(void* settings, byte* key, nuint keyLen, Measured* output, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_set(void* settings, byte* key, nuint keyLen, double value, double stdDev, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_set_named(void* settings, byte* key, nuint keyLen, byte* setKey, nuint setKeyLen, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_apply_yaml(void* settings, byte* text, nuint textLen, nuint* applied, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_apply_env_text(void* settings, byte* text, nuint textLen, nuint* applied, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_apply_env_var(void* settings, byte* name, nuint nameLen, byte* value, nuint valueLen, int* used, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_yaml(void* settings, byte* buffer, nuint capacity, nuint* needed, Detail* detail);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_info_count(nuint* output);

    [LibraryImport(Lib)]
    internal static partial int rm_blackhole_settings_info(nuint index, NativeInfo* output, Detail* detail);
}
