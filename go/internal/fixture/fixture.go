// Package fixture reads the reference data of the library in place: the files of spec/ and
// tests/data/ in the repository. It copies nothing.
package fixture

import (
	"bufio"
	"errors"
	"fmt"
	"math"
	"os"
	"path/filepath"
	"strconv"
	"strings"
)

// Root finds the repository root: the nearest parent folder with a Cargo.toml and a spec/ folder.
// The variable RMB_REPO_ROOT overrides the search.
func Root() (string, error) {
	if root := os.Getenv("RMB_REPO_ROOT"); root != "" {
		return root, nil
	}
	dir, err := os.Getwd()
	if err != nil {
		return "", err
	}
	for {
		_, e1 := os.Stat(filepath.Join(dir, "Cargo.toml"))
		_, e2 := os.Stat(filepath.Join(dir, "spec"))
		if e1 == nil && e2 == nil {
			return dir, nil
		}
		parent := filepath.Dir(dir)
		if parent == dir {
			return "", errors.New("fixture: repository root not found")
		}
		dir = parent
	}
}

// Table is a tab separated file: the first line is the header; empty lines and lines that start
// with # are ignored. Each row is a map from the column name to the text.
type Table struct {
	Header []string
	Rows   []map[string]string
}

// Read reads the file at the path (relative to the repository root, for example
// "spec/config_cases.tsv" or "tests/data/kerr.tsv"). A file with no header line (the first
// line starting with #) gets the columns of the names that the caller gives.
func Read(rel string, columns ...string) (*Table, error) {
	root, err := Root()
	if err != nil {
		return nil, err
	}
	file, err := os.Open(filepath.Join(root, filepath.FromSlash(rel)))
	if err != nil {
		return nil, err
	}
	defer func() { _ = file.Close() }()
	table := &Table{Header: columns}
	scanner := bufio.NewScanner(file)
	scanner.Buffer(make([]byte, 1<<20), 1<<24)
	for scanner.Scan() {
		line := strings.TrimRight(scanner.Text(), "\r")
		if strings.TrimSpace(line) == "" || strings.HasPrefix(line, "#") {
			continue
		}
		cells := strings.Split(line, "\t")
		if table.Header == nil {
			table.Header = cells
			continue
		}
		row := make(map[string]string, len(cells))
		for i, name := range table.Header {
			if i < len(cells) {
				row[name] = cells[i]
			}
		}
		table.Rows = append(table.Rows, row)
	}
	return table, scanner.Err()
}

// Float reads a number of a data file: a decimal text, inf, -inf or nan.
func Float(text string) (float64, error) {
	switch text {
	case "inf":
		return math.Inf(1), nil
	case "-inf":
		return math.Inf(-1), nil
	case "nan":
		return math.NaN(), nil
	}
	v, err := strconv.ParseFloat(text, 64)
	if err != nil {
		return 0, fmt.Errorf("fixture: bad number %q", text)
	}
	return v, nil
}

// Unescape turns \n, \r and \t of the text of spec/config_cases.tsv into the characters.
func Unescape(text string) string {
	return strings.NewReplacer(`\n`, "\n", `\r`, "\r", `\t`, "\t").Replace(text)
}
