using System.Runtime.InteropServices;
using System.Text;

namespace Ricemath.Blackhole;

/// <summary>The form of a config text.</summary>
public enum ConfigForm
{
    /// <summary>The YAML subset of spec/settings.md.</summary>
    Yaml,

    /// <summary>The text of a <c>.env</c> file.</summary>
    Env,
}

/// <summary>
/// The settings: the constants and the coefficients of papers that the functions use. An object never changes;
/// each change gives a new object. The C library parses all text.
/// </summary>
public sealed unsafe class Settings
{
    private const string EnvPrefix = "RICEMATH_BLACKHOLE_";
    private static readonly object Gate = new();
    private static Settings? current;
    private static (nuint Size, nuint Align)? shape;

    private readonly byte[] bytes;

    private Settings(byte[] bytes) => this.bytes = bytes;

    /// <summary>
    /// The settings that a call without a settings argument uses: the defaults, then the file that the variable
    /// <c>RICEMATH_CONFIG</c> names, then the variables <c>RICEMATH_BLACKHOLE_*</c>. Read at the first use.
    /// </summary>
    public static Settings Current
    {
        get
        {
            lock (Gate)
            {
                if (current is null)
                {
                    Settings s = Defaults();
                    string? file = Environment.GetEnvironmentVariable("RICEMATH_CONFIG");
                    if (!string.IsNullOrEmpty(file))
                    {
                        s = s.ApplyText(ReadFile(file), ConfigForm.Yaml).Settings;
                    }

                    current = s.ApplyEnvironment(null);
                }

                return current;
            }
        }
    }

    /// <summary>The settings of the library without any file or variable.</summary>
    public static Settings Defaults()
    {
        using var block = new Block(null);
        Detail d = default;
        Blackhole.Check(Native.rm_blackhole_settings_default(block.Ptr, &d), d);
        return new Settings(block.ToBytes());
    }

    /// <summary>Makes the settings that a call without a settings argument uses.</summary>
    public static void SetDefault(Settings settings)
    {
        ArgumentNullException.ThrowIfNull(settings);
        lock (Gate)
        {
            current = settings;
        }
    }

    /// <summary>The defaults with the YAML text of a file applied.</summary>
    public static Settings FromFile(string path) => Defaults().ApplyText(ReadFile(path), ConfigForm.Yaml).Settings;

    /// <summary>The defaults with the variables <c>RICEMATH_BLACKHOLE_*</c> applied (the process environment when null).</summary>
    public static Settings FromEnvironment(IReadOnlyDictionary<string, string>? environment = null) =>
        Defaults().ApplyEnvironment(environment);

    /// <summary>Applies config text; gives the new settings and the number of lines applied.</summary>
    public ApplyResult ApplyText(string text, ConfigForm form)
    {
        byte[] raw = Encoding.UTF8.GetBytes(text);
        using var block = new Block(bytes);
        Detail d = default;
        nuint applied = 0;
        int status;
        fixed (byte* p = raw)
        {
            status = form == ConfigForm.Yaml
                ? Native.rm_blackhole_settings_apply_yaml(block.Ptr, p, (nuint)raw.Length, &applied, &d)
                : Native.rm_blackhole_settings_apply_env_text(block.Ptr, p, (nuint)raw.Length, &applied, &d);
        }

        Blackhole.Check(status, d);
        return new ApplyResult(new Settings(block.ToBytes()), (int)applied);
    }

    /// <summary>A copy with one value and its standard deviation set.</summary>
    public Settings With(string key, double value, double stdDev = 0)
    {
        byte[] k = Encoding.UTF8.GetBytes(key);
        using var block = new Block(bytes);
        Detail d = default;
        int status;
        fixed (byte* kp = k)
        {
            status = Native.rm_blackhole_settings_set(block.Ptr, kp, (nuint)k.Length, value, stdDev, &d);
        }

        Blackhole.Check(status, d);
        return new Settings(block.ToBytes());
    }

    /// <summary>A copy with one exact fraction set; a bad fraction leaves this object unchanged.</summary>
    public Settings WithFraction(string key, long numerator, long denominator)
    {
        byte[] k = Encoding.UTF8.GetBytes(key);
        using var block = new Block(bytes);
        Detail d = default;
        int status;
        fixed (byte* kp = k)
        {
            status = Native.rm_blackhole_settings_set_fraction(block.Ptr, kp, (nuint)k.Length, numerator, denominator, &d);
        }

        Blackhole.Check(status, d);
        return new Settings(block.ToBytes());
    }

    /// <summary>The native 64-bit FNV-1a fingerprint of the settings YAML, not a security hash.</summary>
    public ulong Fingerprint()
    {
        using var block = new Block(bytes);
        Detail d = default;
        ulong output;
        Blackhole.Check(Native.rm_blackhole_settings_fingerprint(block.Ptr, &output, &d), d);
        return output;
    }

    /// <summary>Checks that every native setting is finite and in its permitted range.</summary>
    public void Validate()
    {
        using var block = new Block(bytes);
        Detail d = default;
        Blackhole.Check(Native.rm_blackhole_settings_validate(block.Ptr, &d), d);
    }

    /// <summary>A copy with a field set to a named set (for example <c>constants</c> to <c>codata2022_iau2015</c>).</summary>
    public Settings With(string key, string setName)
    {
        byte[] k = Encoding.UTF8.GetBytes(key);
        byte[] n = Encoding.UTF8.GetBytes(setName);
        using var block = new Block(bytes);
        Detail d = default;
        int status;
        fixed (byte* kp = k)
        fixed (byte* np = n)
        {
            status = Native.rm_blackhole_settings_set_named(block.Ptr, kp, (nuint)k.Length, np, (nuint)n.Length, &d);
        }

        Blackhole.Check(status, d);
        return new Settings(block.ToBytes());
    }

    /// <summary>The value and the standard deviation of a key, for example <c>constants.speed_of_light</c>.</summary>
    public Measured Get(string key)
    {
        byte[] k = Encoding.UTF8.GetBytes(key);
        using var block = new Block(bytes);
        Detail d = default;
        Measured m;
        int status;
        fixed (byte* kp = k)
        {
            status = Native.rm_blackhole_settings_get(block.Ptr, kp, (nuint)k.Length, &m, &d);
        }

        Blackhole.Check(status, d);
        return m;
    }

    /// <summary>The settings as YAML text (the text that <see cref="ApplyText"/> reads).</summary>
    public string ToYaml()
    {
        using var block = new Block(bytes);
        Detail d = default;
        nuint needed = 0;
        int status = Native.rm_blackhole_settings_yaml(block.Ptr, null, 0, &needed, &d);
        if (status != 4)
        {
            Blackhole.Check(status, d);
        }

        var buffer = new byte[(int)needed + 1];
        fixed (byte* p = buffer)
        {
            Blackhole.Check(Native.rm_blackhole_settings_yaml(block.Ptr, p, (nuint)buffer.Length, &needed, &d), d);
        }

        return Encoding.UTF8.GetString(buffer, 0, (int)needed);
    }

    /// <summary>One row for each setting: key, value, standard deviation, unit, citation, locator and description.</summary>
    public IReadOnlyList<SettingInfo> Describe()
    {
        nuint count = 0;
        Blackhole.Check(Native.rm_blackhole_settings_info_count(&count), default);
        var rows = new List<SettingInfo>();
        for (nuint i = 0; i < count; i++)
        {
            NativeInfo info;
            Detail d = default;
            Blackhole.Check(Native.rm_blackhole_settings_info(i, &info, &d), d);
            string key = Blackhole.Text(info.Key, info.KeyLen);
            Measured m;
            try
            {
                m = Get(key);
            }
            catch (BlackholeException)
            {
                m = new Measured(double.NaN, double.NaN);
            }

            rows.Add(new SettingInfo(key, m.Value, m.StdDev, Blackhole.Text(info.Unit, info.UnitLen),
                Blackhole.Text(info.Citation, info.CitationLen), Blackhole.Text(info.Locator, info.LocatorLen),
                Blackhole.Text(info.Text, info.TextLen)));
        }

        return rows;
    }

    /// <summary>The settings block for a call; null gives <see cref="Current"/>.</summary>
    internal static Block Open(Settings? settings) => new((settings ?? Current).bytes);

    private static string ReadFile(string path)
    {
        try
        {
            return File.ReadAllText(path, Encoding.UTF8);
        }
        catch (IOException)
        {
            throw new BlackholeException("Io", "file", "cannot read the file " + path);
        }
        catch (UnauthorizedAccessException)
        {
            throw new BlackholeException("Io", "file", "cannot read the file " + path);
        }
    }

    private Settings ApplyEnvironment(IReadOnlyDictionary<string, string>? environment)
    {
        var pairs = new List<KeyValuePair<string, string>>();
        if (environment is null)
        {
            foreach (System.Collections.DictionaryEntry e in Environment.GetEnvironmentVariables())
            {
                pairs.Add(new((string)e.Key, (string?)e.Value ?? string.Empty));
            }
        }
        else
        {
            pairs.AddRange(environment);
        }

        // A value before its _SD, a set before its coefficients.
        var names = pairs.Where(p => p.Key.StartsWith(EnvPrefix, StringComparison.Ordinal))
            .OrderBy(p => p.Key.EndsWith("_SD", StringComparison.Ordinal))
            .ThenBy(p => p.Key.Contains("__", StringComparison.Ordinal))
            .ThenBy(p => p.Key, StringComparer.Ordinal)
            .ToList();
        Settings s = this;
        foreach (var pair in names)
        {
            byte[] name = Encoding.UTF8.GetBytes(pair.Key);
            byte[] value = Encoding.UTF8.GetBytes(pair.Value);
            using var block = new Block(s.bytes);
            Detail d = default;
            int used;
            int status;
            fixed (byte* np = name)
            fixed (byte* vp = value)
            {
                status = Native.rm_blackhole_settings_apply_env_var(block.Ptr, np, (nuint)name.Length, vp, (nuint)value.Length, &used, &d);
            }

            try
            {
                Blackhole.Check(status, d);
            }
            catch (BlackholeException e)
            {
                throw new BlackholeException(e.Kind, pair.Key, e.Reason);
            }

            s = new Settings(block.ToBytes());
        }

        return s;
    }

    private static (nuint Size, nuint Align) Shape()
    {
        if (shape is null)
        {
            nuint size, align;
            Blackhole.Check(Native.rm_blackhole_settings_size(&size), default);
            Blackhole.Check(Native.rm_blackhole_settings_align(&align), default);
            shape = (size, align);
        }

        return shape.Value;
    }

    /// <summary>An aligned block of native memory with a copy of the settings.</summary>
    internal sealed class Block : IDisposable
    {
        private readonly nuint size;
        private void* pointer;

        public Block(byte[]? source)
        {
            (nuint s, nuint a) = Shape();
            size = s;
            pointer = NativeMemory.AlignedAlloc(s, a);
            if (source is null)
            {
                NativeMemory.Clear(pointer, s);
            }
            else
            {
                source.AsSpan().CopyTo(new Span<byte>(pointer, (int)s));
            }
        }

        public void* Ptr => pointer;

        public byte[] ToBytes() => new Span<byte>(pointer, (int)size).ToArray();

        public void Dispose()
        {
            if (pointer != null)
            {
                NativeMemory.AlignedFree(pointer);
                pointer = null;
            }
        }
    }
}
