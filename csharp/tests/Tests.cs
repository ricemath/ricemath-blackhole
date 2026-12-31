using System.Globalization;
using System.Text.RegularExpressions;
using Ricemath.Blackhole;

namespace Ricemath.Blackhole.Tests;

internal static partial class Tests
{
    private const string ModeKey = "berti06_l2_m2_n0";

    private static void Require(bool condition, string message)
    {
        if (!condition)
        {
            throw new InvalidOperationException(message);
        }
    }

    private static string Pascal(string name) =>
        string.Concat(name.Split('_').Select(p => p.Length == 0 ? p : char.ToUpperInvariant(p[0]) + p[1..]));

    private static double Parse(string text) => text switch
    {
        "inf" => double.PositiveInfinity,
        "-inf" => double.NegativeInfinity,
        "nan" => double.NaN,
        _ => double.Parse(text, CultureInfo.InvariantCulture),
    };

    private static bool Close(double got, double want, double tolerance)
    {
        if (double.IsNaN(want) || double.IsInfinity(want))
        {
            return got.Equals(want);
        }

        double scale = Math.Abs(want) > tolerance ? Math.Abs(want) : 1;
        return Math.Abs(got - want) <= tolerance * scale;
    }

    // ---- coverage -------------------------------------------------------------------------------------------

    /// <summary>The C# method names that the C header needs, with the C name of each.</summary>
    internal static List<(string Method, string CName)> Needed(string header)
    {
        var found = new SortedDictionary<string, string>(StringComparer.Ordinal);
        foreach (Match m in Regex.Matches(File.ReadAllText(header), @"^int32_t rm_blackhole_(\w+)\(", RegexOptions.Multiline))
        {
            string name = m.Groups[1].Value;
            if (name is "settings_fingerprint" or "settings_set_fraction" or "settings_validate")
            {
                string method = name switch
                {
                    "settings_fingerprint" => "Fingerprint",
                    "settings_set_fraction" => "WithFraction",
                    _ => "Validate",
                };
                found[method] = "rm_blackhole_" + name;
                continue;
            }

            if (name.StartsWith("settings_", StringComparison.Ordinal))
            {
                continue;
            }

            string suffix = string.Empty;
            if (name.EndsWith("_propagate", StringComparison.Ordinal))
            {
                name = name[..^"_propagate".Length];
                suffix = "Propagate";
            }
            else if (name.EndsWith("_u", StringComparison.Ordinal))
            {
                name = name[..^2];
                suffix = "U";
            }
            else if (name.EndsWith("_with", StringComparison.Ordinal))
            {
                name = name[..^"_with".Length];
            }

            found[Pascal(name) + suffix] = "rm_blackhole_" + m.Groups[1].Value;
        }

        return found.Select(p => (p.Key, p.Value)).ToList();
    }

    /// <summary>The functions of the header that csharp/ lacks and the page does not explain.</summary>
    internal static List<string> Missing(string csharpDir, string header)
    {
        var needed = Needed(header);
        Require(needed.Count > 0, "no function found in the C header");
        string code = string.Join("\n", new[] { "src", "generated" }
            .Select(d => Path.Combine(csharpDir, d))
            .Where(Directory.Exists)
            .SelectMany(d => Directory.GetFiles(d, "*.cs", SearchOption.AllDirectories))
            .Select(File.ReadAllText));
        string pagePath = Path.Combine(csharpDir, "README.md");
        string[] page = File.Exists(pagePath) ? File.ReadAllLines(pagePath) : Array.Empty<string>();
        var missing = new List<string>();
        foreach (var (method, cname) in needed)
        {
            if (Regex.IsMatch(code, @"\b" + method + @"\("))
            {
                continue;
            }

            // A line "- `name`: reason" of the page names the function; "not written yet" is not a reason.
            bool explained = page.Any(l => l.Contains('`' + cname + '`', StringComparison.Ordinal)
                && Regex.IsMatch(l, @"`: \S")
                && !l.Contains("not written yet", StringComparison.OrdinalIgnoreCase));
            if (!explained)
            {
                missing.Add(method);
            }
        }

        return missing;
    }

    internal static void Coverage(string root)
    {
        string header = Path.Combine(root, "capi", "include", "ricemath_blackhole.h");
        var missing = Missing(Path.Combine(root, "csharp"), header);
        Require(missing.Count == 0, "missing in csharp/: " + string.Join(", ", missing));
        Require(Needed(header).Count > 50, "the header gave too few functions");
        Require(Blackhole.Functions.Count > 0, "Blackhole.Functions is empty");
    }

    internal static void CoverageFails(string root)
    {
        string source = Path.Combine(root, "csharp");
        string copy = Path.Combine(Path.GetTempPath(), "rmb-cs-cov-" + Guid.NewGuid().ToString("N"));
        try
        {
            foreach (string sub in new[] { "src", "generated" })
            {
                Directory.CreateDirectory(Path.Combine(copy, sub));
                foreach (string f in Directory.GetFiles(Path.Combine(source, sub), "*.cs"))
                {
                    File.Copy(f, Path.Combine(copy, sub, Path.GetFileName(f)));
                }
            }

            File.Copy(Path.Combine(source, "README.md"), Path.Combine(copy, "README.md"));
            string header = Path.Combine(root, "capi", "include", "ricemath_blackhole.h");
            Require(Missing(copy, header).Count == 0, "the copy must be complete first");
            foreach (string method in new[] { "BatchHorizonRadiusRg", "BatchIscoRadiusRg", "BatchPhotonOrbitRadiusRg",
                "BatchIscoEfficiency", "BatchOrbitalFrequencyHz", "BatchGwFrequencyHz", "BatchStrainAmplitudeFaceOn",
                "WithFraction", "Fingerprint", "Validate" })
            {
                string relative = method.StartsWith("Batch", StringComparison.Ordinal) ? "generated/Functions.g.cs" : "src/Settings.cs";
                string target = Path.Combine(copy, relative);
                string original = File.ReadAllText(target);
                File.WriteAllText(target, original.Replace(method + "(", method + "Gone(", StringComparison.Ordinal));
                var gaps = Missing(copy, header);
                Require(gaps.Count == 1 && gaps[0] == method, "coverage did not detect removed " + method);
                File.WriteAllText(target, original);
            }

            string file = Path.Combine(copy, "generated", "Functions.g.cs");
            File.WriteAllText(file, File.ReadAllText(file).Replace("KerrIscoRadiusRgU(", "KerrIscoRadiusRgGone(", StringComparison.Ordinal));
            var missing = Missing(copy, header);
            Require(missing.Count == 1 && missing[0] == "KerrIscoRadiusRgU", "the test did not name the function: " + string.Join(",", missing));
        }
        finally
        {
            Directory.Delete(copy, true);
        }
    }

    // ---- replay ---------------------------------------------------------------------------------------------

    private static Dictionary<string, FunctionInfo> ByShort()
    {
        var map = new Dictionary<string, FunctionInfo>();
        foreach (FunctionInfo f in Blackhole.Functions)
        {
            map.TryAdd(f.Name[(f.Module.Length + 1)..], f);
        }

        return map;
    }

    /// <summary>Each row of tests/data: the function, the mode key or null, the inputs and the value.</summary>
    private static List<(FunctionInfo Fn, string? Mode, double[] X, double Want)> Rows(string root)
    {
        var map = ByShort();
        var rows = new List<(FunctionInfo, string?, double[], double)>();
        foreach (string path in Directory.GetFiles(Path.Combine(root, "tests", "data"), "*.tsv").Where(p => Path.GetFileName(p) != "plain_api.tsv").OrderBy(p => p, StringComparer.Ordinal))
        {
            foreach (string line in File.ReadAllLines(path))
            {
                string[] cells = line.Split('\t');
                if (cells[0] == "function")
                {
                    continue;
                }

                string[] id = cells[0].Split(':');
                if (!map.TryGetValue(id[0], out FunctionInfo? fn))
                {
                    continue;
                }

                string? mode = id.Length > 1 ? id[1] : null;
                int n = fn.InputCount;
                string? value = cells.Skip(n + 1).FirstOrDefault(c => c.Length > 0);
                if (value is null)
                {
                    continue;
                }

                rows.Add((fn, mode, cells.Skip(1).Take(n).Select(Parse).ToArray(), Parse(value)));
            }
        }

        return rows;
    }

    internal static void Replay(string root)
    {
        var rows = Rows(root);
        Require(rows.Count > 100, "too few reference rows: " + rows.Count);
        int checkedRows = 0;
        foreach (var (fn, mode, x, want) in rows)
        {
            double got;
            try
            {
                got = fn.PlainCall(mode ?? (fn.TakesModeKey ? ModeKey : null), x, null);
            }
            catch (BlackholeException)
            {
                continue; // a row outside the range of the function
            }

            checkedRows++;
            Require(Close(got, want, 1e-6), $"{fn.Name}({string.Join(", ", x)}) gave {got}, the reference is {want}");
        }

        Require(checkedRows > 0.9 * rows.Count, $"only {checkedRows} of {rows.Count} rows were checked");
    }

    // ---- errors ---------------------------------------------------------------------------------------------

    internal static void Errors()
    {
        Require(Blackhole.Functions.Count > 50, "too few functions");
        foreach (FunctionInfo fn in Blackhole.Functions)
        {
            string? mode = fn.TakesModeKey ? ModeKey : null;
            double[] bad = Enumerable.Repeat(double.NaN, fn.InputCount).ToArray();
            var e = Assert<BlackholeException>(() => fn.PlainCall(mode, bad, null), fn.Name);
            Require(e.Kind.Length > 0 && e.Reason.Length > 0, fn.Name + ": kind or reason is empty");
            Require(e.Argument.Length > 0, fn.Name + ": the argument name is empty");
            var measured = bad.Select(v => new Measured(v, 0)).ToArray();
            Assert<BlackholeException>(() => fn.UncertainCall(mode, measured, null), fn.Name + " _u");
            Assert<BlackholeException>(() => fn.PropagateCall(mode, bad, new double[fn.InputCount], null, null), fn.Name + " _propagate");
        }

        var range = Assert<BlackholeException>(() => Blackhole.KerrIscoRadiusRg(2), "spin 2");
        Require(range.Kind == "OutOfRange" && range.Argument == "spin", $"got {range.Kind} {range.Argument}");
        var sd = Assert<BlackholeException>(() => Blackhole.KerrIscoRadiusRgU(new Measured(0.5, -1)), "negative std dev");
        Require(sd.Kind == "BadStdDev", "got " + sd.Kind);
        Assert<BlackholeException>(() => Blackhole.RemnantQnmQualityFactor("no_such_mode", 0.5), "unknown mode");
        Assert<BlackholeException>(
            () => Blackhole.KerrIscoRadiusRgPropagate(new[] { 0.5 }, new[] { 0.1 }, new double[2, 2]), "wrong matrix size");
    }

    private static T Assert<T>(Action action, string what)
        where T : Exception
    {
        try
        {
            action();
        }
        catch (T e)
        {
            return e;
        }

        throw new InvalidOperationException(what + ": no " + typeof(T).Name);
    }

    // ---- uncertain forms ------------------------------------------------------------------------------------

    internal static void Uncertain(string root)
    {
        var first = new Dictionary<string, (string? Mode, double[] X)>();
        foreach (var (fn, mode, x, _) in Rows(root))
        {
            if (!first.ContainsKey(fn.Name) && x.All(double.IsFinite))
            {
                try
                {
                    fn.PlainCall(mode ?? (fn.TakesModeKey ? ModeKey : null), x, null);
                    first[fn.Name] = (mode, x);
                }
                catch (BlackholeException)
                {
                }
            }
        }

        // A function without a valid reference row gets the first of a few constant input vectors that it accepts.
        foreach (FunctionInfo fn in Blackhole.Functions.Where(f => !first.ContainsKey(f.Name)))
        {
            foreach (double v in new[] { 0.5, 0.3, 1.0, 2.0, 10.0, 1e6 })
            {
                double[] x = Enumerable.Repeat(v, fn.InputCount).ToArray();
                try
                {
                    fn.PlainCall(fn.TakesModeKey ? ModeKey : null, x, null);
                    first[fn.Name] = (null, x);
                    break;
                }
                catch (BlackholeException)
                {
                }
            }
        }

        Require(first.Count > 0.8 * Blackhole.Functions.Count, $"only {first.Count} functions have valid inputs");
        int checkedForms = 0;
        foreach (FunctionInfo fn in Blackhole.Functions)
        {
            if (!first.TryGetValue(fn.Name, out var row))
            {
                continue;
            }

            string? mode = row.Mode ?? (fn.TakesModeKey ? ModeKey : null);
            double plain = fn.PlainCall(mode, row.X, null);
            double[] sds = row.X.Select(v => Math.Abs(v) * 0.01).ToArray();
            Uncertain u;
            try
            {
                u = fn.UncertainCall(mode, row.X.Zip(sds, (v, s) => new Measured(v, s)).ToArray(), null);
            }
            catch (BlackholeException e) when (e.Kind == "Unavailable")
            {
                continue; // the derivative is not finite at this input: a documented error, not a failure
            }

            checkedForms++;
            Require(Close(u.Value, plain, 1e-12), fn.Name + ": _u value differs from the plain value");
            Require(u.StdDev >= 0 && !double.IsNaN(u.StdDev), fn.Name + ": bad std dev");
            int n = fn.InputCount;
            var identity = new double[n, n];
            for (int i = 0; i < n; i++)
            {
                identity[i, i] = 1;
            }

            var p = fn.PropagateCall(mode, row.X, sds, identity, null);
            Require(p.Gradient.Length == n, fn.Name + ": gradient length");
            Require(Close(p.Output.Value, plain, 1e-12), fn.Name + ": propagate value");
            Require(Close(p.Output.StdDev, u.StdDev, 1e-9), fn.Name + ": propagate std dev differs from _u");
        }

        Require(checkedForms > 0.5 * Blackhole.Functions.Count, $"only {checkedForms} functions were checked");

    }

    // ---- settings -------------------------------------------------------------------------------------------

    private static string Unescape(string text) =>
        text.Replace("\\n", "\n", StringComparison.Ordinal).Replace("\\r", "\r", StringComparison.Ordinal)
            .Replace("\\t", "\t", StringComparison.Ordinal);

    internal static void ConfigCases(string root)
    {
        var cases = File.ReadAllLines(Path.Combine(root, "spec", "config_cases.tsv"))
            .Where(l => !l.StartsWith('#'))
            .Select(l => l.Split('\t'))
            .Where(c => c.Length >= 4)
            .ToList();
        Require(cases.Count > 30, "too few cases: " + cases.Count);
        foreach (string[] c in cases)
        {
            Settings start = Settings.Defaults();
            Settings after = start;
            string[] expect = c[3].Split(' ');
            try
            {
                var result = start.ApplyText(Unescape(c[2]), c[1] == "yaml" ? ConfigForm.Yaml : ConfigForm.Env);
                Require(expect[0] == "ok", c[0] + ": expected an error");
                Require(result.Applied == int.Parse(expect[1], CultureInfo.InvariantCulture), c[0] + ": applied " + result.Applied);
                after = result.Settings;
            }
            catch (BlackholeException e)
            {
                Require(expect[0] == "error", c[0] + ": unexpected error " + e.Message);
                Require(e.Kind == expect[1], $"{c[0]}: kind {e.Kind}, expected {expect[1]}");
                Require(e.Line == int.Parse(expect[2], CultureInfo.InvariantCulture), $"{c[0]}: line {e.Line}");
            }

            string checks = c.Length >= 5 ? c[4] : string.Empty;
            foreach (string pair in checks.Split(';', StringSplitOptions.RemoveEmptyEntries))
            {
                string[] kv = pair.Split('=');
                string[] nums = kv[1].Split(' ');
                Measured got = after.Get(kv[0]);
                Require(Close(got.Value, Parse(nums[0]), 1e-12) && Close(got.StdDev, Parse(nums[1]), 1e-12),
                    $"{c[0]}: {kv[0]} is {got}");
            }
        }
    }

    internal static void SettingsApi()
    {
        Settings saved = Settings.Current;
        try
        {
            Settings defaults = Settings.Defaults();
            Measured c = defaults.Get("constants.speed_of_light");
            Require(c.Value == 299792458 && c.StdDev == 0, "speed of light: " + c);
            double baseline = Blackhole.KerrGravitationalRadius(1, defaults);
            Settings fast = defaults.With("constants.speed_of_light", 3e8);
            Require(Blackhole.KerrGravitationalRadius(1, fast) != baseline, "the setting did not change the result");
            Require(defaults.Get("constants.speed_of_light").Value == 299792458, "a settings object changed");

            Settings.SetDefault(fast);
            Require(Blackhole.KerrGravitationalRadius(1) == Blackhole.KerrGravitationalRadius(1, fast), "SetDefault");
            Settings.SetDefault(defaults);

            string yaml = fast.ToYaml();
            Require(yaml.Contains("speed_of_light", StringComparison.Ordinal), "yaml has no speed_of_light");
            Require(Defaults2().ApplyText(yaml, ConfigForm.Yaml).Settings.Get("constants.speed_of_light").Value == 3e8, "yaml round trip");

            string file = Path.Combine(Path.GetTempPath(), "rmb-cs-" + Guid.NewGuid().ToString("N") + ".yaml");
            File.WriteAllText(file, "blackhole:\n  constants.speed_of_light: 3e8\n");
            try
            {
                Require(Settings.FromFile(file).Get("constants.speed_of_light").Value == 3e8, "FromFile");
            }
            finally
            {
                File.Delete(file);
            }

            Assert<BlackholeException>(() => Settings.FromFile(file), "missing file");
            var env = new Dictionary<string, string> { ["RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT"] = "3e8", ["PATH"] = "/x" };
            Require(Settings.FromEnvironment(env).Get("constants.speed_of_light").Value == 3e8, "FromEnvironment");
            var badEnv = new Dictionary<string, string> { ["RICEMATH_BLACKHOLE_NO_SUCH_KEY"] = "1" };
            var e = Assert<BlackholeException>(() => Settings.FromEnvironment(badEnv), "bad variable");
            Require(e.Argument == "RICEMATH_BLACKHOLE_NO_SUCH_KEY", "the error does not name the variable");
            Assert<BlackholeException>(() => defaults.With("no.such.key", 1), "unknown key");

            var rows = defaults.Describe();
            Require(rows.Count > 5 && rows.Any(r => r.Key == "constants" && r.Citation.Length > 0 && r.Text.Length > 0), "Describe: " + rows.Count);
        }
        finally
        {
            Settings.SetDefault(saved);
        }
    }

    private static Settings Defaults2() => Settings.Defaults();

    // ---- threads and page -----------------------------------------------------------------------------------

    internal static void Threads()
    {
        double want = Blackhole.KerrIscoRadiusRg(0.5);
        double wantU = Blackhole.KerrIscoRadiusRgU(new Measured(0.5, 0.01)).StdDev;
        var errors = new List<string>();
        var threads = Enumerable.Range(0, 4).Select(_ => new Thread(() =>
        {
            for (int i = 0; i < 2000; i++)
            {
                double got = Blackhole.KerrIscoRadiusRg(0.5);
                double gotU = Blackhole.KerrIscoRadiusRgU(new Measured(0.5, 0.01)).StdDev;
                if (got != want || gotU != wantU || Blackhole.KerrGravitationalRadius(1, Settings.Current) <= 0)
                {
                    lock (errors)
                    {
                        errors.Add("different result");
                    }

                    return;
                }
            }
        })).ToList();
        threads.ForEach(t => t.Start());
        threads.ForEach(t => t.Join());
        Require(errors.Count == 0, "a thread got a different result");
    }

    internal static void Page(string root)
    {
        string page = File.ReadAllText(Path.Combine(root, "csharp", "README.md"));
        Require(page.Contains("<!-- user-page -->", StringComparison.Ordinal), "the page has no mark");
        Match code = Regex.Match(page, "```csharp\n(.*?)```", RegexOptions.Singleline);
        Require(code.Success, "the page has no csharp block");
        Require(code.Groups[1].Value == File.ReadAllText(Path.Combine(root, "csharp", "example", "Program.cs")),
            "the code block differs from csharp/example/Program.cs");
        Require(Regex.IsMatch(page, "```text\n.+?```", RegexOptions.Singleline), "the page has no output block");
        Require(!page.Contains("not written yet", StringComparison.OrdinalIgnoreCase), "the page has 'not written yet'");
    }
}
