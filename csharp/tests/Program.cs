using System.Diagnostics;
using Ricemath.Blackhole;

namespace Ricemath.Blackhole.Tests;

internal static class Program
{
    private static int Main(string[] args)
    {
        string root = Repo.Root();
        var tests = new (string Name, Action Body)[]
        {
            ("coverage: each function of the C header is in csharp/ or named in the page with a reason", () => Tests.Coverage(root)),
            ("coverage: a copy without one function fails and names it", () => Tests.CoverageFails(root)),
            ("replay: the reference data agrees at 1e-6", () => Tests.Replay(root)),
            ("errors: one invalid input for each function gives a BlackholeException", Tests.Errors),
            ("uncertain: the _u and _propagate forms agree with the plain form", () => Tests.Uncertain(root)),
            ("settings: the cases of spec/config_cases.tsv", () => Tests.ConfigCases(root)),
            ("settings: defaults, file, environment, default, yaml, describe", Tests.SettingsApi),
            ("batch: reference rows, settings, empty arrays and errors", () => Tests.BatchReplay(root)),
            ("settings: exact fractions, fingerprints and validation", () => Tests.ExactSettings(root)),
            ("threads: four threads give the same results", Tests.Threads),
            ("page: csharp/README.md has the mark and the example of the page", () => Tests.Page(root)),
        };
        int failed = 0;
        foreach (var (name, body) in tests)
        {
            var watch = Stopwatch.StartNew();
            try
            {
                body();
                Console.WriteLine($"PASS {name} ({watch.ElapsedMilliseconds} ms)");
            }
            catch (Exception e)
            {
                failed++;
                Console.WriteLine($"FAIL {name}: {e.Message}");
            }
        }

        Console.WriteLine(failed == 0 ? "csharp tests: all passed" : $"csharp tests: {failed} failed");
        return failed == 0 ? 0 : 1;
    }
}

internal static class Repo
{
    public static string Root()
    {
        string? env = Environment.GetEnvironmentVariable("RMB_REPO_ROOT");
        if (!string.IsNullOrEmpty(env))
        {
            return env;
        }

        var dir = new DirectoryInfo(AppContext.BaseDirectory);
        while (dir is not null && !File.Exists(Path.Combine(dir.FullName, "capi", "include", "ricemath_blackhole.h")))
        {
            dir = dir.Parent;
        }

        return dir?.FullName ?? throw new InvalidOperationException("repository root not found");
    }
}
