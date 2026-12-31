using System.Globalization;
using System.Text;
using Ricemath.Blackhole;

namespace Ricemath.Blackhole.Tests;

internal static partial class Tests
{
    internal static void BatchReplay(string root)
    {
        // Given oracle rows, when batched, then every result matches the reference and scalar bits.
        var calls = new (string Short, Func<double[][], Settings, double[]> Call)[]
        {
            ("horizon_radius_rg", (x, _) => Blackhole.BatchHorizonRadiusRg(x[0])),
            ("isco_radius_rg", (x, _) => Blackhole.BatchIscoRadiusRg(x[0])),
            ("photon_orbit_radius_rg", (x, _) => Blackhole.BatchPhotonOrbitRadiusRg(x[0])),
            ("isco_efficiency", (x, _) => Blackhole.BatchIscoEfficiency(x[0])),
            ("orbital_frequency_hz", (x, s) => Blackhole.BatchOrbitalFrequencyHz(x[0], x[1], x[2], s)),
            ("gw_frequency_hz", (x, s) => Blackhole.BatchGwFrequencyHz(x[0], x[1], s)),
            ("strain_amplitude_face_on", (x, s) => Blackhole.BatchStrainAmplitudeFaceOn(x[0], x[1], x[2], s)),
        };
        Settings defaults = Settings.Defaults();
        Settings changed = defaults.With("constants.speed_of_light", defaults.Get("constants.speed_of_light").Value * 2);
        var rows = Rows(root);
        foreach (var (shortName, call) in calls)
        {
            var valid = rows.Where(r => r.Fn.Name == (shortName is "gw_frequency_hz" or "strain_amplitude_face_on" ? "gw_" : "kerr_") + shortName)
                .Where(r =>
                {
                    try { r.Fn.PlainCall(r.Mode, r.X, defaults); return true; }
                    catch (BlackholeException) { return false; }
                }).ToArray();
            Require(valid.Length > 0, shortName + ": no oracle rows");
            double[][] inputs = Enumerable.Range(0, valid[0].X.Length)
                .Select(i => valid.Select(r => r.X[i]).ToArray()).ToArray();
            foreach (Settings settings in new[] { defaults, changed })
            {
                double[] output = call(inputs, settings);
                Require(output.Length == valid.Length, shortName + ": output length");
                for (int i = 0; i < output.Length; i++)
                {
                    double scalar = valid[i].Fn.PlainCall(valid[i].Mode, valid[i].X, settings);
                    Require(BitConverter.DoubleToInt64Bits(output[i]) == BitConverter.DoubleToInt64Bits(scalar), shortName + ": scalar bits");
                    if (ReferenceEquals(settings, defaults))
                    {
                        Require(Close(output[i], valid[i].Want, 1e-6), shortName + ": oracle value");
                    }
                }
            }

            double[] singleton = call(inputs.Select(a => new[] { a[0] }).ToArray(), defaults);
            Require(singleton.Length == 1 && singleton[0] == valid[0].Fn.PlainCall(valid[0].Mode, valid[0].X, defaults), shortName + ": singleton");
            Require(call(inputs.Select(_ => Array.Empty<double>()).ToArray(), defaults).Length == 0, shortName + ": empty batch");
            double[][] bad = inputs.Select(a => a.ToArray()).ToArray();
            bad[0][0] = double.NaN;
            Assert<BlackholeException>(() => call(bad, defaults), shortName + ": invalid element");
            if (bad.Length > 1)
            {
                bad[1] = Array.Empty<double>();
                Assert<BlackholeException>(() => call(bad, defaults), shortName + ": unequal lengths");
            }

            for (int i = 0; i < inputs.Length; i++)
            {
                double[][] nullInput = inputs.Select(a => a.ToArray()).ToArray();
                nullInput[i] = null!;
                Assert<ArgumentNullException>(() => call(nullInput, defaults), shortName + ": null input");
            }
        }
    }

    internal static void ExactSettings(string root)
    {
        // Given generated fraction config cases, when set through the API, then YAML and fingerprints agree.
        Settings start = Settings.Defaults();
        start.Validate();
        ulong before = start.Fingerprint();
        int checkedCases = 0;
        foreach (string line in File.ReadLines(Path.Combine(root, "spec", "config_cases.tsv")))
        {
            string[] cells = line.Split('\t');
            if (cells.Length < 4 || cells[1] != "yaml") { continue; }
            string text = Unescape(cells[2]);
            var match = System.Text.RegularExpressions.Regex.Match(text, @"^  ([\w.]+): (-?\d+)/(-?\d+)$", System.Text.RegularExpressions.RegexOptions.Multiline);
            if (!match.Success
                || !long.TryParse(match.Groups[2].Value, CultureInfo.InvariantCulture, out long num)
                || !long.TryParse(match.Groups[3].Value, CultureInfo.InvariantCulture, out long den)) { continue; }
            string key = match.Groups[1].Value;
            if (cells[3].StartsWith("ok", StringComparison.Ordinal))
            {
                Settings set = start.WithFraction(key, num, den);
                Settings parsed = start.ApplyText(text, ConfigForm.Yaml).Settings;
                set.Validate();
                Require(set.ToYaml() == parsed.ToYaml(), cells[0] + ": fraction YAML");
                Require(set.Fingerprint() == parsed.Fingerprint(), cells[0] + ": fraction fingerprint");
                ulong hash = 14695981039346656037UL;
                foreach (byte b in Encoding.UTF8.GetBytes(set.ToYaml())) { hash = unchecked((hash ^ b) * 1099511628211UL); }
                Require(set.Fingerprint() == hash, cells[0] + ": FNV-1a YAML bytes");
            }
            else
            {
                var error = Assert<BlackholeException>(() => start.WithFraction(key, num, den), cells[0]);
                Require(error.Kind == cells[3].Split(' ')[1], cells[0] + ": error kind");
            }

            Require(start.Fingerprint() == before, cells[0] + ": original mutated");
            checkedCases++;
        }

        Require(checkedCases > 0, "no exact fraction cases replayed");
        Require(start.Fingerprint() != start.WithFraction("constants.speed_of_light", 1, 1).Fingerprint(), "changed settings must change fingerprint");
        Assert<BlackholeException>(() => start.WithFraction("unknown_key", 1, 1), "unknown fraction key");
        Require(start.Fingerprint() == before, "failed fraction changed original");
    }
}
