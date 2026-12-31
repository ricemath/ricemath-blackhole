//! The config text forms of `spec/settings.md` sections 3 and 4: a small YAML subset and the `.env` form.
//!
//! One parser serves both forms. It knows no field: it finds keys through the table of
//! `settings.rs`. It does not allocate memory.

use crate::settings::{SET_SLOTS, SLOTS, Settings, Target, resolve, slot_ok};
use crate::uncertain::Measured;
use core::fmt;

/// The section name of this library in a config file.
const SECTION: &str = "blackhole";
/// The start of the name of each environment variable of this library.
const ENV_PREFIX: &str = "RICEMATH_BLACKHOLE_";

/// The kind of a config error.
///
/// ```
/// use ricemath_blackhole::{ConfigErrorKind, Settings};
/// let e = Settings::from_yaml("blackhole:\n  nope: 1\n").unwrap_err();
/// assert_eq!(e.kind, ConfigErrorKind::UnknownKey);
/// ```
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
#[non_exhaustive]
pub enum ConfigErrorKind {
    /// The key is not a setting of this library.
    UnknownKey,
    /// The name is not a named set of that field.
    UnknownSet,
    /// The text is not a finite number.
    BadNumber,
    /// The value is outside its range.
    OutOfRange,
    /// A standard deviation is negative.
    NegativeStdDev,
    /// The text is not in the accepted form.
    BadSyntax,
    /// A block is deeper than two levels below the section name.
    TooDeep,
    /// A key occurs two times.
    DuplicateKey,
    /// The section occurs two times.
    DuplicateSection,
    /// Correct YAML outside the accepted subset (a list, an anchor, a flow mapping).
    NotSupported,
}

impl ConfigErrorKind {
    /// The text of the kind.
    ///
    /// ```
    /// # use ricemath_blackhole::ConfigErrorKind;
    /// assert_eq!(ConfigErrorKind::TooDeep.text(), "the block is deeper than two levels");
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#configerrorkindtext`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub const fn text(self) -> &'static str {
        match self {
            Self::UnknownKey => "unknown key",
            Self::UnknownSet => "unknown set name",
            Self::BadNumber => "the value is not a finite number",
            Self::OutOfRange => "the value is outside its range",
            Self::NegativeStdDev => "the standard deviation is negative",
            Self::BadSyntax => "the text is not in the accepted form",
            Self::TooDeep => "the block is deeper than two levels",
            Self::DuplicateKey => "the key occurs two times",
            Self::DuplicateSection => "the section occurs two times",
            Self::NotSupported => "correct YAML that this parser does not accept",
        }
    }
}

/// An error of the config text, with the line (first line 1; 0 for a call of `set`) and the
/// byte range of the key or value that is wrong.
///
/// ```
/// use ricemath_blackhole::Settings;
/// let e = Settings::from_yaml("blackhole:\n  nope: 1\n").unwrap_err();
/// assert_eq!((e.line, e.start, e.end), (2, 13, 17));
/// assert_eq!(e.to_string(), "line 2: unknown key");
/// ```
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ConfigError {
    /// The kind of the error.
    pub kind: ConfigErrorKind,
    /// The line number, first line 1; 0 for a call of `set`.
    pub line: u32,
    /// The first byte of the wrong text.
    pub start: u32,
    /// The byte after the wrong text.
    pub end: u32,
}

impl ConfigError {
    pub(crate) const fn call(kind: ConfigErrorKind) -> Self {
        Self {
            kind,
            line: 0,
            start: 0,
            end: 0,
        }
    }
}

impl fmt::Display for ConfigError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "line {}: {}", self.line, self.kind.text())
    }
}

#[cfg(feature = "std")]
impl core::error::Error for ConfigError {}

/// One `key: value` of the text.
pub(crate) struct Item<'a> {
    parent: &'a str,
    child: &'a str,
    value: &'a str,
    line: u32,
    key: (u32, u32),
    val: (u32, u32),
    fold: bool,
}

type Visit<'v> = &'v mut dyn FnMut(&Item<'_>) -> Result<(), ConfigError>;

#[derive(Clone, Copy, PartialEq, Eq)]
enum Phase {
    All,
    Set,
    Value,
    Sd,
}

fn u(n: usize) -> u32 {
    u32::try_from(n).unwrap_or(u32::MAX)
}

/// The byte range of `sub` in `text` (`sub` is a part of `text`).
fn range(text: &str, sub: &str) -> (u32, u32) {
    let start = (sub.as_ptr() as usize).wrapping_sub(text.as_ptr() as usize);
    (u(start), u(start + sub.len()))
}

fn err(kind: ConfigErrorKind, line: u32, r: (u32, u32)) -> ConfigError {
    ConfigError {
        kind,
        line,
        start: r.0,
        end: r.1,
    }
}

/// The text without a comment: a `#` at the start or after a space starts one (not inside quotes).
fn strip_comment(s: &str) -> &str {
    let mut quote = 0u8;
    let mut prev = b' ';
    for (i, &b) in s.as_bytes().iter().enumerate() {
        if quote != 0 {
            if b == quote {
                quote = 0;
            }
        } else if (b == b'\'' || b == b'"') && (prev == b' ' || prev == b':') {
            quote = b;
        } else if b == b'#' && (prev == b' ' || prev == b'\t' || i == 0) {
            return s.get(..i).unwrap_or(s);
        }
        prev = b;
    }
    s
}

/// A value without its quotes. `None` when a quote is not closed.
fn unquote(v: &str) -> Option<&str> {
    let b = v.as_bytes();
    match b.first() {
        Some(&q) if q == b'\'' || q == b'"' => {
            let inner = v.get(1..v.len().checked_sub(1)?)?;
            if b.len() >= 2 && b.last() == Some(&q) && !inner.as_bytes().contains(&q) {
                Some(inner)
            } else {
                None
            }
        }
        _ => Some(v),
    }
}

fn word_ok(s: &str) -> bool {
    s.bytes()
        .all(|b| b.is_ascii_alphanumeric() || matches!(b, b'_' | b'.' | b'+' | b'-'))
}

/// The value of the number text of config text, for the `.yml` form and for the `.env` form: a
/// decimal number or a fraction `p/q` (section 4 of `spec/exact.md`). `None` when the text is not a
/// finite number.
fn number(text: &str) -> Option<f64> {
    if !text.contains('/') {
        return text.parse::<f64>().ok().filter(|v| v.is_finite());
    }
    let (p, q) = text.split_once('/')?;
    let (negative, p) = match p.as_bytes().first()? {
        b'-' => (true, &p[1..]),
        b'+' => (false, &p[1..]),
        _ => (false, p),
    };
    let digits = |s: &str| {
        if s.is_empty() || s.len() > 19 || !s.bytes().all(|b| b.is_ascii_digit()) {
            return None;
        }
        s.parse::<i64>().ok()
    };
    let (p, q) = (digits(p)?, digits(q)?);
    crate::exact::fraction(if negative { -p } else { p }, q)
}

fn key_ok(s: &str) -> bool {
    !s.is_empty()
        && s.bytes()
            .all(|b| b.is_ascii_alphanumeric() || matches!(b, b'_' | b'.'))
}

fn bytes_of<'a>(parent: &'a str, child: &'a str) -> impl Iterator<Item = u8> + 'a {
    // A block key `set` names the field of its parent.
    let (p, c) = if !parent.is_empty() && child == "set" {
        ("", parent)
    } else {
        (parent, child)
    };
    p.bytes()
        .chain((!p.is_empty()).then_some(b'.'))
        .chain(c.bytes())
}

/// State of the restricted YAML scanner; borrowed names always refer to the input text.
#[derive(Default)]
struct YamlScan<'a> {
    in_section: bool,
    seen: bool,
    started: bool,
    indent1: Option<usize>,
    indent2: Option<usize>,
    open: Option<&'a str>,
    pending: Option<ConfigError>,
}

impl<'a> YamlScan<'a> {
    fn section(&mut self, text: &str, content: &str, line_no: u32) -> Result<(), ConfigError> {
        if content == "---" && !self.started {
            self.started = true;
            return Ok(());
        }
        self.started = true;
        let Some(colon) = content.find(':') else {
            self.in_section = false;
            return Ok(());
        };
        let name = content.get(..colon).unwrap_or("").trim_end();
        if name != SECTION {
            self.in_section = false;
            return Ok(());
        }
        if self.seen {
            return Err(err(
                ConfigErrorKind::DuplicateSection,
                line_no,
                range(text, name),
            ));
        }
        self.seen = true;
        self.in_section = true;
        self.indent1 = None;
        self.indent2 = None;
        self.open = None;
        let v = content.get(colon + 1..).unwrap_or("").trim();
        if !v.is_empty() {
            let kind = if v.starts_with(['{', '[']) {
                ConfigErrorKind::NotSupported
            } else {
                ConfigErrorKind::BadSyntax
            };
            return Err(err(kind, line_no, range(text, v)));
        }
        Ok(())
    }

    fn check_pending(&mut self, indent: usize) -> Result<(), ConfigError> {
        if let Some(p) = self.pending.take() {
            if !(self.in_section && self.indent2.is_some_and(|i2| indent > i2)) {
                return Err(p);
            }
        }
        Ok(())
    }

    fn level(
        &mut self,
        indent: usize,
        line_no: u32,
        whole: (u32, u32),
    ) -> Result<bool, ConfigError> {
        let level2 = match self.indent1 {
            None => {
                self.indent1 = Some(indent);
                false
            }
            Some(i1) if indent == i1 => false,
            Some(i1) if indent < i1 => return Err(err(ConfigErrorKind::BadSyntax, line_no, whole)),
            Some(_) => match self.indent2 {
                _ if self.open.is_none() => {
                    return Err(err(ConfigErrorKind::BadSyntax, line_no, whole));
                }
                None => {
                    self.indent2 = Some(indent);
                    true
                }
                Some(i2) if indent == i2 => true,
                Some(i2) if indent > i2 => {
                    return Err(err(ConfigErrorKind::TooDeep, line_no, whole));
                }
                Some(_) => return Err(err(ConfigErrorKind::BadSyntax, line_no, whole)),
            },
        };
        Ok(level2)
    }

    fn line(
        &mut self,
        text: &'a str,
        raw: &'a str,
        line_no: u32,
    ) -> Result<Option<Item<'a>>, ConfigError> {
        let line = raw.strip_suffix('\r').unwrap_or(raw);
        let indent = line.bytes().take_while(|&b| b == b' ').count();
        let rest = line.get(indent..).unwrap_or("");
        let content = strip_comment(rest).trim_end();
        if content.trim().is_empty() {
            return Ok(None);
        }
        self.check_pending(indent)?;
        if self.in_section && rest.starts_with('\t') {
            return Err(err(
                ConfigErrorKind::BadSyntax,
                line_no,
                range(text, content),
            ));
        }
        if indent == 0 {
            self.section(text, content, line_no)?;
            return Ok(None);
        }
        if !self.in_section {
            return Ok(None);
        }
        let whole = range(text, content);
        if rest.starts_with('\t') {
            return Err(err(ConfigErrorKind::BadSyntax, line_no, whole));
        }
        let level2 = self.level(indent, line_no, whole)?;
        let (key, vtext) = yaml_pair(text, content, line_no, whole)?;
        if !level2 {
            self.indent2 = None;
            self.open = None;
        }
        if vtext.is_empty() {
            if level2 {
                self.pending = Some(err(ConfigErrorKind::BadSyntax, line_no, whole));
            } else {
                self.open = Some(key);
            }
            return Ok(None);
        }
        if vtext.starts_with(['[', '{', '&', '*', '!', '|', '>']) {
            return Err(err(
                ConfigErrorKind::NotSupported,
                line_no,
                range(text, vtext),
            ));
        }
        let Some(value) = unquote(vtext) else {
            return Err(err(ConfigErrorKind::BadSyntax, line_no, range(text, vtext)));
        };
        if vtext.len() == value.len() && !word_ok(value) && !value.contains('/') {
            return Err(err(ConfigErrorKind::BadSyntax, line_no, range(text, vtext)));
        }
        let parent = if level2 { self.open.unwrap_or("") } else { "" };
        Ok(Some(Item {
            parent,
            child: key,
            value,
            line: line_no,
            key: range(text, key),
            val: range(text, value),
            fold: false,
        }))
    }
}

fn yaml_pair<'a>(
    text: &str,
    content: &'a str,
    line_no: u32,
    whole: (u32, u32),
) -> Result<(&'a str, &'a str), ConfigError> {
    if content == "-"
        || content.starts_with("- ")
        || content.starts_with(['[', '{', '&', '*', '!', '|', '>'])
    {
        return Err(err(ConfigErrorKind::NotSupported, line_no, whole));
    }
    let colon = content
        .char_indices()
        .find(|&(i, c)| {
            c == ':'
                && content
                    .get(i + 1..)
                    .is_some_and(|t| t.is_empty() || t.starts_with(' '))
        })
        .map(|(i, _)| i);
    let Some(colon) = colon else {
        return Err(err(ConfigErrorKind::BadSyntax, line_no, whole));
    };
    let key = content.get(..colon).unwrap_or("").trim_end();
    let vtext = content.get(colon + 1..).unwrap_or("").trim();
    if !key_ok(key) {
        return Err(err(ConfigErrorKind::BadSyntax, line_no, range(text, key)));
    }
    Ok((key, vtext))
}

/// Scans the section in input order and stops before limit (0 means no limit).
fn scan_yaml(
    text: &str,
    check_dups: bool,
    limit: u32,
    visit: Visit<'_>,
) -> Result<usize, ConfigError> {
    let mut count = 0;
    let mut state = YamlScan::default();
    for (n, raw) in text.split('\n').enumerate() {
        let line_no = u(n + 1);
        if limit != 0 && line_no >= limit {
            break;
        }
        let Some(item) = state.line(text, raw, line_no)? else {
            continue;
        };
        if check_dups {
            let mut found = false;
            scan_yaml(text, false, line_no, &mut |earlier: &Item<'_>| {
                if bytes_of(earlier.parent, earlier.child).eq(bytes_of(item.parent, item.child)) {
                    found = true;
                }
                Ok(())
            })?;
            if found {
                return Err(err(ConfigErrorKind::DuplicateKey, line_no, item.key));
            }
        }
        visit(&item)?;
        count += 1;
    }
    if let Some(pending) = state.pending {
        return Err(pending);
    }
    Ok(count)
}

/// Scans `.env` text; `visit` gets each line of this library.
fn scan_env(text: &str, visit: Visit<'_>) -> Result<usize, ConfigError> {
    let mut count = 0usize;
    for (n, raw) in text.split('\n').enumerate() {
        let line_no = u(n + 1);
        let line = raw.strip_suffix('\r').unwrap_or(raw).trim();
        if line.is_empty() || line.starts_with('#') {
            continue;
        }
        let line = line.strip_prefix("export ").map_or(line, str::trim_start);
        let (name, value) = match line.split_once('=') {
            Some((a, b)) => (a.trim_end(), b.trim()),
            None => (line, ""),
        };
        let Some(rest) = name.strip_prefix(ENV_PREFIX) else {
            continue;
        };
        if !line.contains('=') {
            return Err(err(ConfigErrorKind::BadSyntax, line_no, range(text, line)));
        }
        let Some(value) = unquote(value) else {
            return Err(err(ConfigErrorKind::BadSyntax, line_no, range(text, value)));
        };
        visit(&env_item(text, rest, name, value, line_no))?;
        count += 1;
    }
    Ok(count)
}

fn env_item<'a>(text: &str, rest: &'a str, name: &'a str, value: &'a str, line: u32) -> Item<'a> {
    let (parent, child) = rest.split_once("__").unwrap_or(("", rest));
    Item {
        parent,
        child,
        value,
        line,
        key: range(text, name),
        val: range(text, value),
        fold: true,
    }
}

impl Settings {
    fn apply_item(&mut self, it: &Item<'_>, phase: Phase) -> Result<(), ConfigError> {
        let fail = |kind: ConfigErrorKind, r: (u32, u32)| err(kind, it.line, r);
        let Some(target) = resolve(it.parent, it.child, it.fold) else {
            return Err(fail(ConfigErrorKind::UnknownKey, it.key));
        };
        match target {
            Target::Set(i) => {
                let entry = SET_SLOTS
                    .get(i)
                    .ok_or_else(|| fail(ConfigErrorKind::UnknownKey, it.key))?;
                if (phase == Phase::All || phase == Phase::Set) && !(entry.select)(self, it.value) {
                    return Err(fail(ConfigErrorKind::UnknownSet, it.val));
                }
            }
            Target::Value { slot, sd } => {
                let entry = SLOTS
                    .get(slot)
                    .ok_or_else(|| fail(ConfigErrorKind::UnknownKey, it.key))?;
                let Some(v) = number(it.value) else {
                    return Err(fail(ConfigErrorKind::BadNumber, it.val));
                };
                let old = (entry.get)(self);
                if sd {
                    if v < 0.0 {
                        return Err(fail(ConfigErrorKind::NegativeStdDev, it.val));
                    }
                    if phase == Phase::All || phase == Phase::Sd {
                        (entry.put)(self, crate::uncertain::raw(old.value(), v));
                    }
                } else {
                    if !slot_ok(entry, crate::uncertain::raw(v, 0.0)) {
                        return Err(fail(ConfigErrorKind::OutOfRange, it.val));
                    }
                    if phase == Phase::All || phase == Phase::Value {
                        (entry.put)(self, crate::uncertain::raw(v, 0.0));
                    }
                }
            }
        }
        Ok(())
    }

    /// Checks all lines on a copy in the order of the text, then applies them in three passes
    /// (named sets, values, standard deviations), so the order of lines does not matter.
    fn run(
        &mut self,
        scan: &dyn Fn(Visit<'_>) -> Result<usize, ConfigError>,
    ) -> Result<usize, ConfigError> {
        let mut probe = *self;
        let n = scan(&mut |it| probe.apply_item(it, Phase::All))?;
        let mut next = *self;
        for phase in [Phase::Set, Phase::Value, Phase::Sd] {
            scan(&mut |it| next.apply_item(it, phase))?;
        }
        *self = next;
        Ok(n)
    }

    /// Applies the section `blackhole` of YAML text. It gives the number of `key: value` lines that
    /// it applied, and it changes nothing when it gives an error.
    ///
    /// # Errors
    /// A [`ConfigError`] with the kind, the line and the byte range.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let mut s = Settings::DEFAULT;
    /// let n = s.apply_yaml("blackhole:\n  constants.speed_of_light: 3e8\n").unwrap();
    /// assert_eq!(n, 1);
    /// assert_eq!(s.constants.speed_of_light.value(), 3e8);
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#settingsapply_yaml`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn apply_yaml(&mut self, text: &str) -> Result<usize, ConfigError> {
        self.run(&|visit| scan_yaml(text, true, 0, visit))
    }

    /// Applies the text of a `.env` file. It gives the number of lines that it applied.
    ///
    /// # Errors
    /// A [`ConfigError`] with the kind, the line and the byte range.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let mut s = Settings::DEFAULT;
    /// s.apply_env_text("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=3e8\n").unwrap();
    /// assert_eq!(s.constants.speed_of_light.value(), 3e8);
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#settingsapply_env_text`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn apply_env_text(&mut self, text: &str) -> Result<usize, ConfigError> {
        self.run(&|visit| scan_env(text, visit))
    }

    /// Applies one environment variable. It gives `false` when the name is not for this library.
    ///
    /// # Errors
    /// A [`ConfigError`] with line 0 and the byte range in `name` or `value`.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let mut s = Settings::DEFAULT;
    /// assert!(s.apply_env_var("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT", "3e8").unwrap());
    /// assert!(!s.apply_env_var("HOME", "/x").unwrap());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#settingsapply_env_var`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn apply_env_var(&mut self, name: &str, value: &str) -> Result<bool, ConfigError> {
        let Some(rest) = name.strip_prefix(ENV_PREFIX) else {
            return Ok(false);
        };
        let value = value.trim();
        let (parent, child) = rest.split_once("__").unwrap_or(("", rest));
        let item = Item {
            parent,
            child,
            value,
            line: 0,
            key: (0, u(name.len())),
            val: (0, u(value.len())),
            fold: true,
        };
        let mut next = *self;
        for phase in [Phase::All, Phase::Set, Phase::Value, Phase::Sd] {
            next.apply_item(&item, phase)?;
        }
        *self = next;
        Ok(true)
    }

    /// The defaults, then [`Settings::apply_yaml`].
    ///
    /// # Errors
    /// A [`ConfigError`] with the kind, the line and the byte range.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let s = Settings::from_yaml("blackhole:\n  constants.speed_of_light: 3e8\n").unwrap();
    /// assert_eq!(s.constants.speed_of_light.value(), 3e8);
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#settingsfrom_yaml`.
    /// Kind: definition; the method section gives the source or the derivation.
    pub fn from_yaml(text: &str) -> Result<Self, ConfigError> {
        let mut s = Self::DEFAULT;
        s.apply_yaml(text)?;
        Ok(s)
    }

    /// The full settings as config text (section 3.3 of `spec/settings.md`).
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// let text = Settings::DEFAULT.yaml().to_string();
    /// assert_eq!(Settings::from_yaml(&text).unwrap(), Settings::DEFAULT);
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#settingsyaml`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn yaml(&self) -> impl fmt::Display + '_ {
        YamlText(self)
    }

    /// FNV-1a (64 bit) of the bytes of the written text. It names a set of settings in a paper or a log.
    /// It is not a security hash.
    ///
    /// ```
    /// # use ricemath_blackhole::Settings;
    /// assert_eq!(Settings::DEFAULT.fingerprint(), Settings::DEFAULT.fingerprint());
    /// ```
    ///
    /// # References
    ///
    /// Method: `docs/methods/config.md#settingsfingerprint`.
    /// Kind: definition; the method section gives the source or the derivation.
    #[must_use]
    pub fn fingerprint(&self) -> u64 {
        use fmt::Write;
        struct Fnv(u64);
        impl Write for Fnv {
            fn write_str(&mut self, s: &str) -> fmt::Result {
                for b in s.bytes() {
                    self.0 = (self.0 ^ u64::from(b)).wrapping_mul(0x0000_0100_0000_01b3);
                }
                Ok(())
            }
        }
        let mut h = Fnv(0xcbf2_9ce4_8422_2325);
        let _ = write!(h, "{}", self.yaml());
        h.0
    }
}

struct YamlText<'a>(&'a Settings);

/// Counts the digits of the mantissa of a number written with `{:e}`.
struct DigitCount(usize, bool);

impl fmt::Write for DigitCount {
    fn write_str(&mut self, s: &str) -> fmt::Result {
        for b in s.bytes() {
            if b == b'e' {
                self.1 = true;
            }
            if !self.1 && b.is_ascii_digit() {
                self.0 += 1;
            }
        }
        Ok(())
    }
}

/// The fraction `p/q` that `yaml()` writes for an exact value (section 4 rule 5 of `spec/exact.md`).
fn written_fraction(v: Measured<f64>) -> Option<(i64, i64)> {
    use fmt::Write;
    let x = v.value();
    if v.std_dev() != 0.0
        || !x.is_finite()
        || libm::floor(x).to_bits() == x.to_bits()
        || libm::fabs(x) > 1e9
    {
        return None;
    }
    let mut count = DigitCount(0, false);
    write!(count, "{x:e}").ok()?;
    if count.0 <= 15 {
        return None;
    }
    (1..=100_000_u32).find_map(|q| {
        // exact-ok: the search bound of a fraction, an integer count
        #[expect(
            clippy::cast_possible_truncation,
            reason = "the product is a rounded value of a bounded search"
        )]
        let p = libm::round(x * f64::from(q)) as i64;
        crate::exact::fraction(p, i64::from(q))
            .filter(|fraction| fraction.to_bits() == x.to_bits())
            .map(|_| (p, i64::from(q)))
    })
}

fn write_measured(
    f: &mut fmt::Formatter<'_>,
    pad: &str,
    name: &str,
    v: Measured<f64>,
    note: &str,
) -> fmt::Result {
    if let Some((p, q)) = written_fraction(v) {
        writeln!(f, "{pad}{name}: {p}/{q}  # {note}")?;
    } else {
        writeln!(f, "{pad}{name}: {}  # {note}", v.value())?;
    }
    if v.std_dev() != 0.0 {
        writeln!(f, "{pad}{name}_sd: {}  # {note}", v.std_dev())?;
    }
    Ok(())
}

impl fmt::Display for YamlText<'_> {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        let s = self.0;
        writeln!(f, "{SECTION}:")?;
        for set in &SET_SLOTS {
            let current = (set.current)(s);
            writeln!(f, "  {}:", set.key)?;
            let mut named = Settings::DEFAULT;
            if (set.select)(&mut named, current) {
                writeln!(f, "    set: {current}  # {current}")?;
            }
            for slot in &SLOTS {
                if let Some(coefficient) = slot
                    .key
                    .strip_prefix(set.key)
                    .and_then(|t| t.strip_prefix('.'))
                {
                    write_measured(f, "    ", coefficient, (slot.get)(s), current)?;
                }
            }
        }
        Ok(())
    }
}
