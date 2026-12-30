package blackhole

import (
	"fmt"
	"os"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"testing"

	"github.com/ricemath/ricemath-blackhole/go/internal/fixture"
)

var coverageModules = []string{"kerr", "accretion", "binary", "gw", "orbit", "remnant", "subgrid", "tde", "winds"}

func pascalName(name string) string {
	var b strings.Builder
	for _, w := range strings.Split(name, "_") {
		if w != "" {
			b.WriteString(strings.ToUpper(w[:1]) + w[1:])
		}
	}
	return b.String()
}

// goNames gives the Go name that the header function needs (the plain form, U, Propagate or Budget), and
// whether the function belongs to a module of the library (the others need a line in go/README.md).
func goNames(name string) (string, bool) {
	for _, m := range coverageModules {
		if !strings.HasPrefix(name, m+"_") {
			continue
		}
		rest := strings.TrimPrefix(name, m+"_")
		suffix := ""
		switch {
		case strings.HasSuffix(rest, "_with"):
			return "", true // the optional settings argument of the plain form
		case strings.HasSuffix(rest, "_u"):
			rest, suffix = strings.TrimSuffix(rest, "_u"), "U"
		case strings.HasSuffix(rest, "_propagate"):
			rest, suffix = strings.TrimSuffix(rest, "_propagate"), "Propagate"
		case strings.HasSuffix(rest, "_budget"):
			rest, suffix = strings.TrimSuffix(rest, "_budget"), "Budget"
		}
		return pascalName(rest) + suffix, true
	}
	return "", false
}

// readmeReasons reads the lines "- `name`: reason" of the page. A reason of "not written yet" is no reason.
func readmeReasons(readme string) map[string]string {
	out := map[string]string{}
	for _, m := range regexp.MustCompile("(?m)^- `(\\w+)`: (.+)$").FindAllStringSubmatch(readme, -1) {
		out[m[1]] = m[2]
	}
	return out
}

var noReason = regexp.MustCompile(`(?i)not written yet|not ported yet|todo|later`)

// coverageGaps gives one text for each function of the header that the Go sources and the page do not cover.
// It gives an error when the header has no function name.
func coverageGaps(header, sources, readme string) ([]string, error) {
	found := regexp.MustCompile(`int32_t rm_blackhole_(\w+)\(`).FindAllStringSubmatch(header, -1)
	if len(found) == 0 {
		return nil, fmt.Errorf("the header has no function name")
	}
	reasons := readmeReasons(readme)
	declared := map[string]bool{}
	for _, d := range regexp.MustCompile(`(?m)^func (?:\(\w+ \*?\w+\) )?(\w+)\(`).FindAllStringSubmatch(sources, -1) {
		declared[d[1]] = true
	}
	var gaps []string
	for _, m := range found {
		name := m[1]
		goName, inModule := goNames(name)
		if inModule && goName == "" {
			continue
		}
		if inModule {
			if declared[goName] {
				continue
			}
			if r, ok := reasons[name]; ok && !noReason.MatchString(r) {
				continue
			}
			gaps = append(gaps, fmt.Sprintf("rm_blackhole_%s: no Go function %s and no reason in go/README.md", name, goName))
			continue
		}
		if r, ok := reasons[name]; !ok || noReason.MatchString(r) {
			gaps = append(gaps, fmt.Sprintf("rm_blackhole_%s: not in go/ and no reason in go/README.md", name))
		}
	}
	sort.Strings(gaps)
	return gaps, nil
}

func coverageInputs(t *testing.T) (header, sources, readme string) {
	t.Helper()
	root, err := fixture.Root()
	if err != nil {
		t.Fatal(err)
	}
	h, err := os.ReadFile(filepath.Join(root, "capi", "include", "ricemath_blackhole.h"))
	if err != nil {
		t.Fatal(err)
	}
	files, _ := filepath.Glob(filepath.Join(root, "go", "*.go"))
	var src strings.Builder
	for _, f := range files {
		if strings.HasSuffix(f, "_test.go") {
			continue
		}
		b, err := os.ReadFile(f)
		if err != nil {
			t.Fatal(err)
		}
		src.Write(b)
	}
	r, err := os.ReadFile(filepath.Join(root, "go", "README.md"))
	if err != nil {
		t.Fatal(err)
	}
	return string(h), src.String(), string(r)
}

func TestHeaderCoverage(t *testing.T) {
	header, sources, readme := coverageInputs(t)
	gaps, err := coverageGaps(header, sources, readme)
	if err != nil {
		t.Fatal(err)
	}
	for _, g := range gaps {
		t.Error(g)
	}
}

func TestHeaderCoverageNamesTheMissingFunction(t *testing.T) {
	header, sources, readme := coverageInputs(t)
	for _, drop := range []string{"IscoRadiusRg", "TidalRadiusRgU", "QnmQualityFactorPropagate", "OrbitalPeriodYr"} {
		cut := strings.Replace(sources, "func "+drop+"(", "func renamed"+drop+"(", 1)
		if cut == sources {
			t.Fatalf("the sources have no function %s", drop)
		}
		gaps, err := coverageGaps(header, cut, readme)
		if err != nil || len(gaps) != 1 || !strings.Contains(gaps[0], "Go function "+drop) {
			t.Errorf("without %s: %v %v", drop, gaps, err)
		}
	}
}

func TestHeaderCoverageFailsOnAHeaderWithNoNames(t *testing.T) {
	_, sources, readme := coverageInputs(t)
	if _, err := coverageGaps("/* no function here */\n", sources, readme); err == nil {
		t.Error("a header with no function names must fail")
	}
}

func TestHeaderCoverageRefusesNotWrittenYet(t *testing.T) {
	header, sources, readme := coverageInputs(t)
	cut := strings.Replace(sources, "func Hellings"+"Downs(", "func renamedHD(", 1)
	bad := readme + "\n- `gw_hellings_downs`: not written yet\n"
	if gaps, _ := coverageGaps(header, cut, bad); len(gaps) != 1 {
		t.Errorf("a reason of not written yet must fail: %v", gaps)
	}
	good := readme + "\n- `gw_hellings_downs`: the curve is in a table of another package\n"
	if gaps, _ := coverageGaps(header, cut, good); len(gaps) != 0 {
		t.Errorf("a real reason must pass: %v", gaps)
	}
}

func TestUserPageAndNamesOfTheLanguage(t *testing.T) {
	_, _, readme := coverageInputs(t)
	if !strings.Contains(readme, "<!-- user-page -->") {
		t.Error("go/README.md has no user page mark")
	}
	if regexp.MustCompile(`(?i)registry|go get|pkg\.go\.dev|published`).MatchString(readme) {
		t.Error("the page must not say that a package is in a registry")
	}
	root, _ := fixture.Root()
	for _, f := range []string{"README.md", "python/README.md", "r/README.md", "wasm/js/README.md", "docs/python.md", "docs/r.md",
		"docs/wasm.md", "docs/c-api.md", "docs/pages/functions.md", "docs/pages/settings.md", "docs/pages/calibrations.md"} {
		b, err := os.ReadFile(filepath.Join(root, f))
		if err != nil {
			t.Fatal(err)
		}
		if !regexp.MustCompile(`\bGo\b`).Match(b) {
			t.Errorf("%s does not name Go", f)
		}
	}
	b, err := os.ReadFile(filepath.Join(root, "CHANGELOG.md"))
	if err != nil || !strings.Contains(string(b), "Go port") {
		t.Errorf("CHANGELOG.md has no line about the Go port: %v", err)
	}
}
