package blackhole

import (
	"hash/fnv"
	"math"
	"os"
	"sort"
	"strconv"
	"strings"
	"sync"
)

// EnvPrefix starts the name of each environment variable of the library.
const EnvPrefix = "RICEMATH_BLACKHOLE_"

// maxExactInt is the largest integer that a float64 holds exactly (the limit of "a/b" text).
const maxExactInt = 1 << 53

// Measured is a value and its standard deviation (0 for an exact number).
type Measured struct {
	Value, SD float64
}

// SettingInfo describes one numeric field or one set field of Settings.
type SettingInfo struct {
	Key, Unit, Citation, Locator string
	Exact                        bool
	Text                         string
}

type valueRange struct {
	lo, hi     float64
	loEx, hiEx bool
}

type namedSet struct {
	Field  int
	Values map[string]Measured
}

// Settings holds every constant, choice and calibration set. It is a value: copy it freely.
// The zero value is not valid; use BuiltinSettings or DefaultSettings.
type Settings struct {
	vals [numSlots]Measured
	sets [numFields]string
}

var (
	slotIndex = indexOf(slotKeys[:])
	fieldIdx  = indexOf(fieldKeys[:])
)

func indexOf(keys []string) map[string]int {
	m := make(map[string]int, len(keys))
	for i, k := range keys {
		m[k] = i
	}
	return m
}

func (r valueRange) holds(v float64) bool {
	if math.IsNaN(v) || math.IsInf(v, 0) {
		return false
	}
	return (v > r.lo || (!r.loEx && v == r.lo)) && (v < r.hi || (!r.hiEx && v == r.hi))
}

// BuiltinSettings gives the defaults of spec/settings.tsv.
func BuiltinSettings() Settings {
	return Settings{vals: slotDefaults, sets: fieldDefaults}
}

// Info lists each numeric field and each set field in the order of spec/settings.tsv.
func Info() []SettingInfo { return append([]SettingInfo(nil), settingInfos...) }

func lookup(key string) (slot int, sdOnly, ok bool) {
	if i, found := slotIndex[key]; found {
		return i, false, true
	}
	if base, found := strings.CutSuffix(key, "_sd"); found {
		if i, found := slotIndex[base]; found {
			return i, true, true
		}
	}
	return 0, false, false
}

// Get reads a value by key. The key "name_sd" gives the standard deviation of "name" as Value.
func (s Settings) Get(key string) (Measured, error) {
	i, sdOnly, ok := lookup(key)
	if !ok {
		return Measured{}, newError(KindUnknownKey, key, "unknown key", 0)
	}
	if sdOnly {
		return Measured{Value: s.vals[i].SD}, nil
	}
	return s.vals[i], nil
}

// Set changes one value by key; the key "name_sd" changes the standard deviation (the Value of m).
// It changes nothing when it returns an error.
func (s *Settings) Set(key string, m Measured) error {
	i, sdOnly, ok := lookup(key)
	if !ok {
		return newError(KindUnknownKey, key, "unknown key", 0)
	}
	sd := m.SD
	if sdOnly {
		sd = m.Value
	}
	if math.IsNaN(sd) || math.IsInf(sd, 0) || sd < 0 {
		return newError(KindNegativeStdDev, key, "the standard deviation must be finite and not negative", 0)
	}
	if sdOnly {
		s.vals[i].SD = sd
		return nil
	}
	if !slotRanges[i].holds(m.Value) {
		return newError(KindOutOfRange, key, "the value is outside its range", 0)
	}
	s.vals[i] = Measured{m.Value, sd}
	return nil
}

// SetNamed selects a named set for a set field (for example "constants").
func (s *Settings) SetNamed(key, setKey string) error {
	f, ok := fieldIdx[key]
	if !ok {
		return newError(KindUnknownKey, key, "unknown key", 0)
	}
	set, ok := namedSets[setKey]
	if !ok || set.Field != f {
		return newError(KindUnknownSet, key, "unknown set "+strconv.Quote(setKey), 0)
	}
	for i := range slotKeys {
		if slotFields[i] == f {
			s.vals[i] = set.Values[slotCoefficients[i]]
		}
	}
	s.sets[f] = setKey
	return nil
}

// SetName gives the key of the named set that a set field holds.
func (s Settings) SetName(key string) (string, error) {
	f, ok := fieldIdx[key]
	if !ok {
		return "", newError(KindUnknownKey, key, "unknown key", 0)
	}
	return s.sets[f], nil
}

// Validate checks each value against its range and each standard deviation.
func (s Settings) Validate() error {
	for i, m := range s.vals {
		if !slotRanges[i].holds(m.Value) {
			return newError(KindOutOfRange, slotKeys[i], "the value is outside its range", 0)
		}
		if math.IsNaN(m.SD) || math.IsInf(m.SD, 0) || m.SD < 0 {
			return newError(KindNegativeStdDev, slotKeys[i], "the standard deviation must be finite and not negative", 0)
		}
	}
	return nil
}

// parseNumber reads decimal text, or a fraction "a/b" of two integers (b above 0, both below 2^53).
func parseNumber(text string) (float64, bool) {
	if num, den, isFrac := strings.Cut(text, "/"); isFrac {
		n, e1 := strconv.ParseInt(num, 10, 64)
		d, e2 := strconv.ParseInt(den, 10, 64)
		if e1 != nil || e2 != nil || d <= 0 || d > maxExactInt || n > maxExactInt || n < -maxExactInt || den[0] == '+' {
			return 0, false
		}
		return float64(n) / float64(d), true
	}
	if text == "" || strings.Trim(text, "0123456789+-.eE") != "" {
		return 0, false
	}
	v, err := strconv.ParseFloat(text, 64)
	if err != nil || math.IsInf(v, 0) || math.IsNaN(v) {
		return 0, false
	}
	return v, true
}

// entry is one `key: value` line of config text.
type entry struct {
	line  int
	key   string
	value string
	name  string // the variable name for an environment entry, used as the argument of an error
}

func unquote(v string) (string, bool) {
	if v == "" || (v[0] != '\'' && v[0] != '"') {
		return v, true
	}
	if len(v) < 2 || v[len(v)-1] != v[0] {
		return "", false
	}
	return v[1 : len(v)-1], true
}

// stripComment removes a comment: # at the start of the line or after a space, outside quotes.
func stripComment(line string) string {
	var quote byte
	for i := 0; i < len(line); i++ {
		c := line[i]
		switch {
		case quote != 0:
			if c == quote {
				quote = 0
			}
		case (c == '\'' || c == '"') && (i == 0 || line[i-1] == ' ' || line[i-1] == ':'):
			quote = c
		case c == '#' && (i == 0 || line[i-1] == ' ' || line[i-1] == '\t'):
			return line[:i]
		}
	}
	return line
}

// splitKV cuts "key: value" at the first colon that ends the text or has a space after it.
func splitKV(content string) (key, val string, ok bool) {
	for i := 0; i < len(content); i++ {
		if content[i] == ':' && (i+1 == len(content) || content[i+1] == ' ' || content[i+1] == '\t') {
			key = strings.TrimSpace(content[:i])
			return key, strings.TrimSpace(content[i+1:]), key != "" && strings.Trim(key, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_.-") == ""
		}
	}
	return "", "", false
}

// parseYAML reads the subset of YAML of spec/settings.md section 3.1 and gives the lines of the
// section blackhole.
func parseYAML(text string) ([]entry, *Error) {
	var out []entry
	var indent1, indent2, pending, pendingIndent int
	var header string
	var inSection, sawSection, started bool
	seen := map[string]bool{}
	for i, raw := range strings.Split(text, "\n") {
		no := i + 1
		body := stripComment(strings.TrimSuffix(raw, "\r"))
		if strings.TrimSpace(body) == "" {
			continue
		}
		indent := len(body) - len(strings.TrimLeft(body, " \t"))
		if strings.Contains(body[:indent], "\t") {
			return nil, newError(KindBadSyntax, "text", "a tab in the indentation", no)
		}
		content := strings.TrimRight(body[indent:], " \t")
		if pending > 0 && indent <= pendingIndent {
			return nil, newError(KindBadSyntax, "text", "a key without a value", pending)
		}
		if indent == 0 {
			if content == "---" && !started {
				continue
			}
			started, inSection, header, indent1, indent2 = true, false, "", 0, 0
			key, val, ok := splitKV(content)
			if !ok {
				return nil, newError(KindBadSyntax, "text", "a line that is not key: value", no)
			}
			if key != "blackhole" {
				continue
			}
			if sawSection {
				return nil, newError(KindDuplicateSection, "blackhole", "the section appears two times", no)
			}
			if val != "" {
				kind := KindBadSyntax
				if strings.ContainsAny(val[:1], "{[") {
					kind = KindNotSupported
				}
				return nil, newError(kind, "blackhole", "the section must be a block", no)
			}
			sawSection, inSection = true, true
			continue
		}
		if !inSection {
			continue
		}
		if content == "-" || strings.HasPrefix(content, "- ") {
			return nil, newError(KindNotSupported, "text", "a list", no)
		}
		key, val, ok := splitKV(content)
		if !ok {
			return nil, newError(KindBadSyntax, "text", "a line that is not key: value", no)
		}
		level := 1
		switch {
		case indent1 == 0:
			indent1 = indent
		case indent == indent1:
			header = ""
		case indent < indent1:
			return nil, newError(KindBadSyntax, "text", "bad indentation", no)
		case header == "":
			return nil, newError(KindBadSyntax, "text", "bad indentation", no)
		case indent2 == 0:
			indent2, level = indent, 2
		case indent == indent2:
			level = 2
		case indent > indent2:
			return nil, newError(KindTooDeep, key, "more than two levels below the section", no)
		default:
			return nil, newError(KindBadSyntax, "text", "bad indentation", no)
		}
		if val != "" && strings.ContainsAny(val[:1], "{[&*!|>") {
			return nil, newError(KindNotSupported, key, "flow, anchor, tag or multi-line text", no)
		}
		full := key
		pending = 0
		if level == 2 {
			if key == "set" {
				full = header
			} else {
				full = header + "." + key
			}
		}
		if val == "" {
			pending, pendingIndent = no, indent
			if level == 1 {
				header = key
			}
			continue
		}
		if level == 1 {
			header = ""
		}
		if seen[full] {
			return nil, newError(KindDuplicateKey, full, "the key appears two times", no)
		}
		seen[full] = true
		v, ok := unquote(val)
		if !ok {
			return nil, newError(KindBadSyntax, full, "a quote is not closed", no)
		}
		out = append(out, entry{line: no, key: full, value: v})
	}
	if pending > 0 {
		return nil, newError(KindBadSyntax, "text", "a key without a value", pending)
	}
	return out, nil
}

// parseEnv reads the text of a .env file (spec/settings.md section 3.2).
func parseEnv(text string) ([]entry, *Error) {
	var out []entry
	seen := map[string]bool{}
	for i, raw := range strings.Split(text, "\n") {
		line := strings.TrimSpace(raw)
		if line == "" || line[0] == '#' {
			continue
		}
		line = strings.TrimSpace(strings.TrimPrefix(line, "export "))
		name, val, hasEq := strings.Cut(line, "=")
		name = strings.TrimSpace(name)
		if !strings.HasPrefix(name, EnvPrefix) {
			continue
		}
		if !hasEq {
			return nil, newError(KindBadSyntax, name, "a name without =", i+1)
		}
		v, ok := unquote(strings.TrimSpace(val))
		if !ok {
			return nil, newError(KindBadSyntax, name, "a quote is not closed", i+1)
		}
		key := envKey(name)
		if seen[key] {
			return nil, newError(KindDuplicateKey, key, "the variable appears two times", i+1)
		}
		seen[key] = true
		out = append(out, entry{line: i + 1, key: key, value: v})
	}
	return out, nil
}

func envKey(name string) string {
	return strings.ReplaceAll(strings.ToLower(strings.TrimPrefix(name, EnvPrefix)), "__", ".")
}

// applyOne applies one entry; the error has the line and the argument of the entry.
func (s *Settings) applyOne(e entry) error {
	var err error
	if _, isField := fieldIdx[e.key]; isField {
		if _, ok := parseNumber(e.value); ok {
			err = newError(KindUnknownSet, e.key, "unknown set "+strconv.Quote(e.value), 0)
		} else {
			err = s.SetNamed(e.key, e.value)
		}
	} else if _, sdOnly, ok := lookup(e.key); !ok {
		err = newError(KindUnknownKey, e.key, "unknown key", 0)
	} else if v, ok := parseNumber(e.value); !ok {
		err = newError(KindBadNumber, e.key, "not a number: "+strconv.Quote(e.value), 0)
	} else if sdOnly {
		err = s.Set(e.key, Measured{Value: v})
	} else {
		err = s.Set(e.key, Measured{Value: v})
	}
	if err != nil {
		ce := err.(*Error)
		ce.Line = e.line
		if e.name != "" {
			ce.Argument = e.name
		}
	}
	return err
}

// applyEntries applies sets first, then values, then standard deviations, so the order of the
// lines does not matter. It changes nothing on error and reports the error of the first line.
func (s *Settings) applyEntries(entries []entry) (int, error) {
	t := *s
	var first *Error
	for pass := 0; pass < 3; pass++ {
		for _, e := range entries {
			class := 1
			if _, isField := fieldIdx[e.key]; isField {
				class = 0
			} else if _, sdOnly, ok := lookup(e.key); ok && sdOnly {
				class = 2
			}
			if class != pass {
				continue
			}
			if err := t.applyOne(e); err != nil {
				if ce := err.(*Error); first == nil || ce.Line < first.Line {
					first = ce
				}
			}
		}
	}
	if first != nil {
		return 0, first
	}
	*s = t
	return len(entries), nil
}

func (s *Settings) applyText(entries []entry, perr *Error) (int, error) {
	if perr != nil {
		return 0, perr
	}
	return s.applyEntries(entries)
}

// ApplyYAML applies config text (spec/settings.md section 3.1) and gives the number of lines applied.
func (s *Settings) ApplyYAML(text string) (int, error) {
	entries, perr := parseYAML(text)
	return s.applyText(entries, perr)
}

// ApplyEnvText applies the text of a .env file and gives the number of lines applied.
func (s *Settings) ApplyEnvText(text string) (int, error) {
	entries, perr := parseEnv(text)
	return s.applyText(entries, perr)
}

// ApplyEnvVar applies one environment variable; false when the name is not for this library.
func (s *Settings) ApplyEnvVar(name, value string) (bool, error) {
	if !strings.HasPrefix(name, EnvPrefix) {
		return false, nil
	}
	_, err := s.applyEntries([]entry{{key: envKey(name), value: strings.TrimSpace(value), name: name}})
	return err == nil, err
}

// FromYAML gives the built-in defaults, then applies the text.
func FromYAML(text string) (Settings, error) {
	s := BuiltinSettings()
	_, err := s.ApplyYAML(text)
	return s, err
}

func formatNumber(v float64) string { return strconv.FormatFloat(v, 'f', -1, 64) }

// YAML writes the full settings as config text (spec/settings.md section 3.3).
func (s Settings) YAML() string {
	var b strings.Builder
	b.WriteString("blackhole:\n")
	line := func(indent, key string, v float64, cite string) {
		b.WriteString(indent + key + ": " + formatNumber(v) + "   # " + cite + "\n")
	}
	pair := func(indent, key string, m Measured, cite string) {
		line(indent, key, m.Value, cite)
		if m.SD != 0 {
			line(indent, key+"_sd", m.SD, cite)
		}
	}
	for _, info := range settingInfos {
		cite, _, _ := strings.Cut(info.Citation, " (")
		f, isField := fieldIdx[info.Key]
		if !isField {
			pair("  ", info.Key, s.vals[slotIndex[info.Key]], cite)
			continue
		}
		b.WriteString("  " + info.Key + ":\n    set: " + s.sets[f] + "   # " + cite + "\n")
		for i := range slotKeys {
			if slotFields[i] == f {
				pair("    ", slotCoefficients[i], s.vals[i], cite)
			}
		}
	}
	return b.String()
}

// Fingerprint is the FNV-1a (64 bit) hash of the bytes of YAML(). It is not a security hash.
func (s Settings) Fingerprint() uint64 {
	h := fnv.New64a()
	_, _ = h.Write([]byte(s.YAML()))
	return h.Sum64()
}

// Description is one row of Describe: a setting with its value and its documentation.
// For a set field Set holds the key of the selected set and Value and StdDev are NaN.
type Description struct {
	Key                           string
	Value, StdDev                 float64
	Set                           string
	Unit, Citation, Locator, Text string
}

// Describe lists each setting with its current value, in the order of spec/settings.tsv.
func (s Settings) Describe() []Description {
	out := make([]Description, 0, len(settingInfos))
	for _, info := range settingInfos {
		d := Description{Key: info.Key, Unit: info.Unit, Citation: info.Citation, Locator: info.Locator, Text: info.Text}
		if f, isField := fieldIdx[info.Key]; isField {
			d.Value, d.StdDev, d.Set = math.NaN(), math.NaN(), s.sets[f]
		} else {
			m := s.vals[slotIndex[info.Key]]
			d.Value, d.StdDev = m.Value, m.SD
		}
		out = append(out, d)
	}
	return out
}

// SettingsFromFile reads a file of the format of spec/settings.md onto the built-in defaults.
func SettingsFromFile(path string) (Settings, error) {
	s := BuiltinSettings()
	data, err := os.ReadFile(path)
	if err != nil {
		return s, &Error{Kind: KindIo, Argument: "file", Reason: "cannot read the file " + strconv.Quote(path), Err: err}
	}
	_, err = s.ApplyYAML(string(data))
	return s, err
}

// SettingsFromEnv applies the variables RICEMATH_BLACKHOLE_* onto the built-in defaults. A nil map
// reads the process environment.
func SettingsFromEnv(environ map[string]string) (Settings, error) {
	s := BuiltinSettings()
	return s, s.applyEnviron(environ)
}

func (s *Settings) applyEnviron(environ map[string]string) error {
	if environ == nil {
		environ = map[string]string{}
		for _, kv := range os.Environ() {
			if k, v, ok := strings.Cut(kv, "="); ok {
				environ[k] = v
			}
		}
	}
	var entries []entry
	var names []string
	for name := range environ {
		if strings.HasPrefix(name, EnvPrefix) {
			names = append(names, name)
		}
	}
	sort.Strings(names)
	for _, name := range names {
		entries = append(entries, entry{key: envKey(name), value: strings.TrimSpace(environ[name]), name: name})
	}
	_, err := s.applyEntries(entries)
	return err
}

// SettingsFromConfig is the order of sources of spec/settings.md section 4: the built-in defaults,
// then the file that RICEMATH_CONFIG names, then the variables RICEMATH_BLACKHOLE_*.
func SettingsFromConfig() (Settings, error) {
	s := BuiltinSettings()
	if path := os.Getenv("RICEMATH_CONFIG"); path != "" {
		var err error
		if s, err = SettingsFromFile(path); err != nil {
			return BuiltinSettings(), err
		}
	}
	err := s.applyEnviron(nil)
	return s, err
}

var state struct {
	mu     sync.Mutex
	loaded bool
	value  Settings
	err    error
}

func loadState() {
	if !state.loaded {
		state.value, state.err = SettingsFromConfig()
		if state.err != nil {
			state.value = BuiltinSettings()
		}
		state.loaded = true
	}
}

// DefaultSettings gives the settings that a call uses when it gets none: SettingsFromConfig, read
// once, unless SetDefaultSettings changed them. When the config is bad, it gives the built-in
// defaults and DefaultSettingsError gives the error.
func DefaultSettings() Settings {
	state.mu.Lock()
	defer state.mu.Unlock()
	loadState()
	return state.value
}

// DefaultSettingsError gives the error of the first read of the config, or nil.
func DefaultSettingsError() error {
	state.mu.Lock()
	defer state.mu.Unlock()
	loadState()
	return state.err
}

// SetDefaultSettings replaces the default settings of the process.
func SetDefaultSettings(s Settings) error {
	if err := s.Validate(); err != nil {
		return err
	}
	state.mu.Lock()
	defer state.mu.Unlock()
	state.value, state.err, state.loaded = s, nil, true
	return nil
}

// Resolve is for a function with an optional settings argument: nil means the default settings.
func Resolve(opt *Settings) Settings {
	if opt == nil {
		return DefaultSettings()
	}
	return *opt
}
