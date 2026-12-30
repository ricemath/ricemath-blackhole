package blackhole

import (
	"go/ast"
	"go/parser"
	"go/token"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"

	"github.com/ricemath/ricemath-blackhole/go/internal/fixture"
)

func TestModuleFile(t *testing.T) {
	data, err := os.ReadFile("go.mod")
	if err != nil {
		t.Fatal(err)
	}
	text := string(data)
	if !strings.Contains(text, "module github.com/ricemath/ricemath-blackhole/go\n") || !strings.Contains(text, "\ngo 1.24\n") ||
		strings.Contains(text, "require") || strings.Contains(text, "toolchain") {
		t.Fatalf("bad go.mod:\n%s", text)
	}
	out, err := exec.Command("go", "list", "-f", "{{.Name}} {{len .Imports}}", ".").Output()
	if err != nil || !strings.HasPrefix(string(out), "blackhole ") {
		t.Fatalf("go list: %q %v", out, err)
	}
}

func TestNoticeMatchesRoot(t *testing.T) {
	root, err := fixture.Root()
	if err != nil {
		t.Fatal(err)
	}
	want, err := os.ReadFile(filepath.Join(root, "NOTICE"))
	if err != nil {
		t.Fatal(err)
	}
	got, err := os.ReadFile("NOTICE")
	if err != nil {
		t.Fatal(err)
	}
	if string(got) != string(want) {
		t.Fatal("go/NOTICE differs from the root NOTICE")
	}
}

func TestGeneratedFileIsCurrent(t *testing.T) {
	root, err := fixture.Root()
	if err != nil {
		t.Fatal(err)
	}
	out, err := exec.Command("python3", "-I", filepath.Join(root, "tools", "gen_go.py"), "--check").CombinedOutput()
	if err != nil {
		t.Fatalf("tools/gen_go.py --check failed: %s %v", out, err)
	}
}

func TestDefaultsEqualDataFiles(t *testing.T) {
	d := BuiltinSettings()
	consts, err := fixture.Read("spec/constants.tsv")
	if err != nil || len(consts.Rows) != 17 {
		t.Fatalf("constants: %v", err)
	}
	for _, r := range consts.Rows {
		v, _ := fixture.Float(r["value"])
		sd, _ := fixture.Float(r["sd"])
		if got, err := d.Get("constants." + r["field"]); err != nil || got != (Measured{v, sd}) {
			t.Fatalf("%s: %+v %v", r["field"], got, err)
		}
	}
	shipped, err := fixture.Read("spec/calibrations/shipped.tsv")
	if err != nil {
		t.Fatal(err)
	}
	for _, r := range shipped.Rows {
		v, _ := fixture.Float(r["value"])
		sd, _ := fixture.Float(r["sd"])
		set, ok := namedSets[r["key"]]
		if !ok || set.Values[r["coefficient"]] != (Measured{v, sd}) {
			t.Fatalf("%s %s differs", r["key"], r["coefficient"])
		}
	}
	info, err := fixture.Read("spec/settings.tsv")
	if err != nil || len(info.Rows) != len(Info()) {
		t.Fatalf("settings.tsv: %v", err)
	}
}

// No number is typed by hand: the hand-written files have no float literal.
func TestNoHandTypedFloats(t *testing.T) {
	files, _ := filepath.Glob("*.go")
	files = append(files, "internal/fixture/fixture.go")
	fset := token.NewFileSet()
	for _, name := range files {
		if strings.HasSuffix(name, "_test.go") || name == "settings_gen.go" {
			continue
		}
		f, err := parser.ParseFile(fset, name, nil, 0)
		if err != nil {
			t.Fatal(err)
		}
		ast.Inspect(f, func(n ast.Node) bool {
			if lit, ok := n.(*ast.BasicLit); ok && lit.Kind == token.FLOAT {
				t.Errorf("%s: float literal %s", fset.Position(lit.Pos()), lit.Value)
			}
			return true
		})
	}
}
