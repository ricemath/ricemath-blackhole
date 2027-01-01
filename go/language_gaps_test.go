package blackhole

import (
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"testing"

	"ricemath.com/blackhole/internal/fixture"
)

// Given the part-two header names, their coverage rows must name existing Go declarations.
func TestLanguageGapPartTwoMappings(t *testing.T) {
	root, err := fixture.Root()
	if err != nil {
		t.Fatal(err)
	}
	table, err := os.ReadFile(filepath.Join(root, "docs", "language-coverage.md"))
	if err != nil {
		t.Fatal(err)
	}
	_, sources, _ := coverageInputs(t)
	mappings := map[string]string{
		"remnant_qnm_frequency_hz_with":                 "QnmFrequencyHz",
		"remnant_qnm_quality_factor":                    "QnmQualityFactor",
		"remnant_qnm_quality_factor_propagate":          "QnmQualityFactorPropagate",
		"remnant_qnm_quality_factor_u":                  "QnmQualityFactorU",
		"remnant_recoil_speed_km_s_with":                "RecoilSpeedKmS",
		"settings_apply_yaml":                           "Settings.ApplyYAML",
		"settings_default":                              "BuiltinSettings",
		"settings_fingerprint":                          "Settings.Fingerprint",
		"settings_get":                                  "Settings.Get",
		"settings_info":                                 "Info",
		"settings_info_count":                           "len(Info())",
		"settings_set":                                  "Settings.Set",
		"settings_set_named":                            "Settings.SetNamed",
		"settings_validate":                             "Settings.Validate",
		"settings_yaml":                                 "Settings.YAML",
		"subgrid_black_hole_growth_rate_msun_yr_with":   "BlackHoleGrowthRateMsunYr",
		"subgrid_capped_bondi_rate_msun_yr_with":        "CappedBondiRateMsunYr",
		"subgrid_density_boost_factor_with":             "DensityBoostFactor",
		"subgrid_thermal_feedback_power_erg_s_with":     "ThermalFeedbackPowerErgS",
		"tde_debris_energy_spread_with":                 "DebrisEnergySpread",
		"tde_fallback_rate_msun_yr_with":                "FallbackRateMsunYr",
		"tde_fallback_time_yr_with":                     "FallbackTimeYr",
		"tde_hills_mass_msun_with":                      "HillsMassMsun",
		"tde_peak_fallback_eddington_ratio_with":        "PeakFallbackEddingtonRatio",
		"tde_peak_fallback_rate_msun_yr_with":           "PeakFallbackRateMsunYr",
		"tde_penetration_factor_with":                   "PenetrationFactor",
		"tde_super_eddington_end_time_yr_with":          "SuperEddingtonEndTimeYr",
		"tde_tidal_radius_rg_with":                      "TidalRadiusRg",
		"tde_tidal_radius_with":                         "TidalRadius",
		"winds_energy_driven_outflow_speed_km_s_with":   "EnergyDrivenOutflowSpeedKmS",
		"winds_energy_driven_shell_speed_km_s_with":     "EnergyDrivenShellSpeedKmS",
		"winds_momentum_driven_critical_mass_msun_with": "MomentumDrivenCriticalMassMsun",
	}
	for header, name := range mappings {
		row := "| go | " + header + " | the name is " + name + " |"
		if !strings.Contains(string(table), row) {
			t.Errorf("no mapping: %s", row)
		}
		decl := "func " + regexp.QuoteMeta(name) + `\(`
		if method, ok := strings.CutPrefix(name, "Settings."); ok {
			decl = `func \(\w+ \*?Settings\) ` + method + `\(`
		}
		if name == "len(Info())" {
			decl = `func Info\(\) \[\]SettingInfo`
		}
		if !regexp.MustCompile(decl).MatchString(sources) {
			t.Errorf("%s maps to an absent declaration: %s", header, name)
		}
		if strings.HasSuffix(header, "_with") {
			decl = `func ` + name + `\([^\n]*settings \.\.\.\*Settings\)`
			if !regexp.MustCompile(decl).MatchString(sources) {
				t.Errorf("%s has no optional settings argument", name)
			}
		}
	}
	// The existing user page documents the float64 API's fraction equivalent.
	const fractionReason = "give the quotient of two numbers to Settings.Set; Go has no separate call for an exact fraction"
	if !strings.Contains(string(table), "| go | settings_set_fraction | "+fractionReason+" |") {
		t.Error("no technical explanation for settings_set_fraction")
	}
}
