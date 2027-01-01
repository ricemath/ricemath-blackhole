"""Writes the generated Fortran files of fortran/ from the C header.

Usage: gen_fortran.py          write the files
       gen_fortran.py --check  fail when a committed file differs (the gate uses this)

Files (in fortran/src/generated/): rmb_kinds.f90 (status constants and kind names), rmb_functions.f90 (the C
interfaces and one Fortran function for each form of each C function) and rmb_dispatch.f90 (call by name, for
the tests). Input: capi/include/ricemath_blackhole.h. The parser of the header is the one of tools/gen_pywrap.py.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import gen_pywrap as pw

OUT = ROOT / "fortran" / "src" / "generated"
BANNER = "! Written by tools/gen_fortran.py from capi/include/ricemath_blackhole.h. Do not edit."


def wrap(head, items, tail, indent="    "):
    """One statement from a head, a comma list and a tail, in lines of at most 100 characters."""
    lines, cur = [], head
    for i, item in enumerate(items):
        piece = item + ("," if i < len(items) - 1 else "") + (tail if i == len(items) - 1 else "")
        if len(cur) + len(piece) + 2 > 100:
            lines.append(cur.rstrip() + " &")
            cur = indent + "  " + piece + " "
        else:
            cur += piece + " "
    lines.append(cur.rstrip())
    return lines


def camel(text):
    return "".join(p.capitalize() for p in text.lower().split("_"))


def render_kinds():
    text = pw.HEADER.read_text()
    defs = re.findall(r"^#define RM_BLACKHOLE_(\w+) (\d+)$", text, re.MULTILINE)
    out = [BANNER, "module rmb_kinds", "  implicit none", "  private", "  public :: rmb_kind_name", ""]
    names = []
    for name, val in defs:
        out.append(f"  integer, parameter, public :: rmb_{name.lower()} = {val}")
        if not name.startswith("WARNING"):
            names.append((val, camel(re.sub(r"^(ERROR|UNCERTAIN|CONFIG)_", "", name))))
    out += ["", "contains", "", "  function rmb_kind_name(kind) result(name)", "    integer, intent(in) :: kind",
            "    character(len=:), allocatable :: name", "    select case (kind)", '    case (0); name = "Ok"']
    for val, nm in names:
        if val != "0":
            out.append(f'    case ({val}); name = "{nm}"')
    out += ['    case default; name = "Status"', "    end select", "  end function rmb_kind_name", "", "end module rmb_kinds", ""]
    return "\n".join(out)


_DECLS = (
    ("const rm_blackhole_settings*", "integer(c_int64_t), intent(in) :: {n}(*)"),
    ("const uint8_t*", "character(kind=c_char), intent(in) :: {n}(*)"),
    ("size_t", "integer(c_size_t), value :: {n}"),
    ("rm_blackhole_measured ", "type(c_measured), value :: {n}"),
    ("rm_blackhole_uncertain*", "type(c_uncertain), intent(inout) :: {n}"),
    ("rm_blackhole_detail*", "type(c_detail), intent(inout) :: {n}"),
    ("const double*", "real(c_double), intent(in) :: {n}(*)"),
    ("double*", "real(c_double), intent(inout) :: {n}"),
    ("double ", "real(c_double), value :: {n}"),
)


def c_decl(param):
    """(name, declaration) of one parameter of a C function."""
    p = param.strip()
    name = p.split()[-1].lstrip("*")
    if name == "correlation" and p.startswith("const double*"):
        return name, f"type(c_ptr), value :: {name}"
    if name == "gradient" and p.startswith("double*"):
        return name, f"real(c_double), intent(inout) :: {name}(*)"
    for prefix, fmt in _DECLS:
        if p.startswith(prefix):
            return name, fmt.format(n=name)
    sys.exit(f"gen_fortran: unknown parameter type: {param}")


def c_interface(module, short, form, params):
    cname = f"rm_blackhole_{module}_{short}" + {"plain": "", "with": "_with", "u": "_u", "propagate": "_propagate"}[form]
    fname = f"c_{module}_{short}" + {"plain": "", "with": "_with", "u": "_u", "propagate": "_propagate"}[form]
    decls = [c_decl(p) for p in params]
    out = wrap(f"    function {fname}(", [d[0] for d in decls], f") bind(c, name=\"{cname}\") result(st)")
    out.append("      import")
    out += [f"      {d[1]}" for d in decls]
    out += ["      integer(c_int32_t) :: st", f"    end function {fname}"]
    return out


def render_function(module, short, forms):
    args, mode = pw.python_args(forms["plain"])
    n = len(args)
    base = f"{module}_{short}"
    with_ = "with" in forms
    u_s = forms["u"][0].startswith("const rm_blackhole_settings*")
    p_s = forms["propagate"][0].startswith("const rm_blackhole_settings*")
    mk = (["mode_key"] if mode else [])
    mk_call = ["mode_key", "int(len(mode_key), c_size_t)"] if mode else []
    mk_decl = ["    character(len=*), intent(in) :: mode_key"] if mode else []
    tail_decl = ["    integer, intent(out), optional :: stat", "    character(len=*), intent(out), optional :: errmsg"]
    sdecl = "    type(settings_t), intent(in), optional, target :: settings"
    out = []

    # plain real form
    sig = mk + args + (["settings"] if with_ else []) + ["stat", "errmsg"]
    out += wrap(f"  function {base}_r(", sig, ") result(res)")
    out += mk_decl + [f"    real(dp), intent(in) :: {a}" for a in args] + ([sdecl] if with_ else []) + tail_decl
    out += ["    real(dp) :: res", "    real(c_double) :: out", "    type(c_detail) :: det", "    integer(c_int32_t) :: st"]
    if with_:
        out.append("    integer(c_int64_t), pointer :: b(:)")
    out += ["    res = nan_value()", "    out = nan_value()"]
    if with_:
        out += ["    b => pick(settings, stat, errmsg)", "    if (.not. associated(b)) return"]
        out += wrap(f"    st = c_{base}_with(", ["b"] + mk_call + args + ["out", "det"], ")")
    else:
        out += wrap(f"    st = c_{base}(", mk_call + args + ["out", "det"], ")")
    out += ["    call report(st, det, stat, errmsg)", "    if (st == 0) res = out", f"  end function {base}_r", ""]

    # propagate form
    sig = mk + ["values", "std_devs", "correlation", "gradient"] + (["settings"] if p_s else []) + ["stat", "errmsg"]
    out += wrap(f"  function {base}_propagate(", sig, ") result(res)")
    out += mk_decl + [f"    real(dp), intent(in) :: values({n}), std_devs({n})",
                      "    real(dp), intent(in), optional, target :: correlation(:,:)",
                      f"    real(dp), intent(out) :: gradient({n})"]
    out += ([sdecl] if p_s else []) + tail_decl
    out += ["    type(uncertain) :: res", "    type(c_uncertain) :: cu", "    type(c_detail) :: det",
            "    integer(c_int32_t) :: st", f"    real(c_double), target :: flat({n * n})", "    type(c_ptr) :: pc"]
    if p_s:
        out.append("    integer(c_int64_t), pointer :: b(:)")
    out += ["    gradient = nan_value()", "    res%value = nan_value()", "    res%std_dev = nan_value()", "    pc = c_null_ptr", "    if (present(correlation)) then",
            f"      if (size(correlation, 1) /= {n} .or. size(correlation, 2) /= {n}) then",
            "        call fail_text(rmb_uncertain_bad_correlation, \"correlation\", &",
            f"          \"must be a square matrix with {n} rows\", stat, errmsg)",
            "        return", "      end if", f"      flat = reshape(correlation, [{n * n}])",
            "      pc = c_loc(flat)", "    end if"]
    if p_s:
        out += ["    b => pick(settings, stat, errmsg)", "    if (.not. associated(b)) return"]
    call = (["b"] if p_s else []) + mk_call + ["values", "std_devs", "pc", "gradient", "cu", "det"]
    out += wrap(f"    st = c_{base}_propagate(", call, ")")
    out += ["    call report(st, det, stat, errmsg)", "    if (st == 0) res = to_uncertain(cu)", f"  end function {base}_propagate", ""]

    # measured form
    m_s = u_s or p_s
    sig = mk + args + (["settings"] if m_s else []) + ["correlation", "stat", "errmsg"]
    out += wrap(f"  function {base}_m(", sig, ") result(res)")
    out += mk_decl + [f"    type(measured), intent(in) :: {a}" for a in args] + ([sdecl] if m_s else [])
    out += ["    real(dp), intent(in), optional :: correlation(:,:)"] + tail_decl
    out += ["    type(uncertain) :: res", "    type(c_uncertain) :: cu", "    type(c_detail) :: det",
            "    integer(c_int32_t) :: st", f"    real(dp) :: grad({n}), vals({n}), sds({n})"]
    if u_s:
        out.append("    integer(c_int64_t), pointer :: b(:)")
    out += ["    res%value = nan_value()", "    res%std_dev = nan_value()"]
    out += wrap("    vals = [", [f"{a}%value" for a in args], "]")
    out += wrap("    sds = [", [f"{a}%std_dev" for a in args], "]")
    out.append("    if (present(correlation)) then")
    pcall = mk + ["vals", "sds", "correlation", "grad"] + (["settings=settings"] if p_s else []) + ["stat=stat", "errmsg=errmsg"]
    out += wrap(f"      res = {base}_propagate(", pcall, ")")
    out += ["      return", "    end if"]
    if u_s:
        out += ["    b => pick(settings, stat, errmsg)", "    if (.not. associated(b)) return"]
    call = (["b"] if u_s else []) + mk_call + [f"cmeas({a})" for a in args] + ["cu", "det"]
    out += wrap(f"    st = c_{base}_u(", call, ")")
    out += ["    call report(st, det, stat, errmsg)", "    if (st == 0) res = to_uncertain(cu)", f"  end function {base}_m", ""]
    return out


def batch_functions():
    """Read batch signatures directly from the C header."""
    pattern = r"^int32_t rm_blackhole_(batch_\w+)\((.*?)\);"
    return [(name, params.split(", ")) for name, params in
            re.findall(pattern, pw.HEADER.read_text(), re.MULTILINE)]


def render_batch(name, params):
    """Render a C interface and a caller-buffer Fortran batch subroutine."""
    has_settings = params[0].startswith("const rm_blackhole_settings*")
    inputs = [p.split()[-1] for p in params if p.startswith("const double*")]
    decls = [c_decl(p) for p in params]
    interface = wrap(f"    function c_{name}(", [d[0] for d in decls],
                     f') bind(c, name="rm_blackhole_{name}") result(st)')
    interface.append("      import")
    for param, (_, decl) in zip(params, decls, strict=True):
        declaration = "real(c_double), intent(inout) :: out(*)" if param == "double* out" else decl
        interface.append("      " + declaration)
    interface += ["      integer(c_int32_t) :: st", f"    end function c_{name}"]
    args = inputs + ["out"] + (["settings"] if has_settings else []) + ["stat", "errmsg"]
    body = wrap(f"  subroutine {name}(", args, ")")
    body += [f"    real(dp), intent(in) :: {a}(:)" for a in inputs]
    body += ["    real(dp), intent(inout) :: out(:)"]
    if has_settings:
        body += ["    type(settings_t), intent(in), optional, target :: settings",
                 "    integer(c_int64_t), pointer :: b(:)"]
    body += ["    integer, intent(out), optional :: stat",
             "    character(len=*), intent(out), optional :: errmsg",
             "    type(c_detail) :: det", "    integer(c_int32_t) :: st"]
    lengths = [f"size({a}) /= size({inputs[0]})" for a in inputs[1:] + ["out"]]
    body.append("    if ( &")
    body += ["      " + condition + (" .or. &" if i < len(lengths) - 1 else ") then")
             for i, condition in enumerate(lengths)]
    body += ['      call fail_text(rmb_bad_argument, "length", &',
             '        "all input and output arrays must have the same length", stat, errmsg)',
             "      return", "    end if"]
    if has_settings:
        body += ["    b => pick(settings, stat, errmsg)", "    if (.not. associated(b)) return"]
    call = (["b"] if has_settings else []) + inputs + [f"size({inputs[0]}, kind=c_size_t)",
                                                      "out", "size(out, kind=c_size_t)", "det"]
    body += wrap(f"    st = c_{name}(", call, ")")
    body += ["    call report(st, det, stat, errmsg)", f"  end subroutine {name}", ""]
    return interface, body


def render_functions(found):
    out = [BANNER, "module rmb_functions", "  use, intrinsic :: iso_c_binding", "  use rmb_kinds",
           "  use rmb_core", "  implicit none", "  private", "  public :: measured, uncertain", ""]
    generics, interfaces, bodies = [], [], []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            base = f"{module}_{short}"
            for form in ("plain", "with", "u", "propagate"):
                if form in forms:
                    interfaces += c_interface(module, short, form, forms[form])
            bodies += render_function(module, short, forms)
            generics.append(base)
    for name, params in batch_functions():
        interface, body = render_batch(name, params)
        interfaces += interface
        bodies += body
        out.append(f"  public :: {name}")
    out.append("  interface")
    out += interfaces
    out.append("  end interface")
    out.append("")
    for base in generics:
        out.append(f"  public :: {base}, {base}_propagate")
        out += wrap(f"  interface {base}\n    module procedure ", [f"{base}_r", f"{base}_m"], "\n  end interface " + base)
    out += ["", "contains", ""] + bodies + ["end module rmb_functions", ""]
    return "\n".join(out)


def render_dispatch(found):
    rows = []
    for module in pw.MODULES:
        for short in sorted(found.get(module, {})):
            args, mode = pw.python_args(found[module][short]["plain"])
            rows.append((f"{module}_{short}", args, mode))
    out = [BANNER, "module rmb_dispatch", "  use, intrinsic :: iso_c_binding", "  use rmb_core", "  use rmb_functions",
           "  implicit none", "  private", "  public :: rmb_names, rmb_arity, rmb_arg_names, rmb_call_plain, rmb_call_u", "",
           f"  integer, parameter, public :: rmb_function_count = {len(rows)}", "contains", ""]
    out += ["  subroutine rmb_names(list)", "    character(len=*), intent(out) :: list(:)"]
    out += [f'    list({i + 1}) = "{r[0]}"' for i, r in enumerate(rows)]
    out += ["  end subroutine rmb_names", ""]
    out += ["  function rmb_arity(name) result(n)", "    character(len=*), intent(in) :: name", "    integer :: n",
            "    select case (name)"]
    out += [f'    case ("{r[0]}"); n = {len(r[1])}' for r in rows]
    out += ["    case default; n = -1", "    end select", "  end function rmb_arity", ""]
    out += ["  function rmb_arg_names(name) result(text)", "    character(len=*), intent(in) :: name",
            "    character(len=:), allocatable :: text", "    select case (name)"]
    for r in rows:
        out += [f'    case ("{r[0]}")', f'      text = "{" ".join(r[1])}"']
    out += ['    case default; text = ""', "    end select", "  end function rmb_arg_names", ""]
    for title, typ, extra, conv in (("plain", "real(dp)", "", "{a}"), ("u", "type(uncertain)", ", sd", "measured({a}, sd({i}))")):
        out += [f"  subroutine rmb_call_{title}(name, mode, x{extra}, value, stat, errmsg)",
                "    character(len=*), intent(in) :: name, mode", "    real(dp), intent(in) :: x(:)"]
        if extra:
            out.append("    real(dp), intent(in) :: sd(:)")
        out += [f"    {typ}, intent(out) :: value", "    integer, intent(out) :: stat", "    character(len=*), intent(out) :: errmsg",
                "    select case (name)"]
        for name, args, mode in rows:
            parts = (["mode"] if mode else []) + [conv.format(a=f"x({i + 1})", i=i + 1) for i in range(len(args))]
            out.append(f'    case ("{name}")')
            out += wrap(f"      value = {name}(", parts + ["stat=stat", "errmsg=errmsg"], ")")
        out += ["    case default", "      stat = -1", '      errmsg = "unknown function"', "    end select",
                f"  end subroutine rmb_call_{title}", ""]
    out.append("end module rmb_dispatch")
    return "\n".join(out) + "\n"


def render_readme_block(found):
    """The list of functions for fortran/README.md: inputs, units and result, in the words of spec/functions."""
    out = ["<!-- functions:start -->"]
    for module in pw.MODULES:
        out += ["", f"### Module `{module}`", ""]
        for short in sorted(found.get(module, {})):
            forms = found[module][short]
            args, mode = pw.python_args(forms["plain"])
            spec = pw.spec_of(short)
            sig = ", ".join((["mode_key"] if mode else []) + args)
            has_s = "with" in forms
            line = f"- `{module}_{short}({sig})`: {spec.get('formula', short)}. Units: {spec.get('units', 'SI')}."
            if "range" in spec:
                line += f" Range: {spec['range']}."
            if has_s:
                line += " Takes `settings`."
            out.append(line)
    out += ["", "### Batch calls", "",
            "Call these subroutines with one array per input and a caller-provided `out` array.",
            "All arrays must have the same length; empty arrays are accepted. A length error leaves",
            "`out` unchanged. An invalid element becomes NaN; valid elements are still evaluated.",
            "The first invalid element sets `stat` and `errmsg`, as for scalar calls.",
            "The `_with` calls take optional `settings`; omitting it uses the package settings.", ""]
    for name, params in batch_functions():
        inputs = [p.split()[-1] for p in params if p.startswith("const double*")]
        args = inputs + ["out"]
        if name.endswith("_with"):
            args += ["settings"]
        args += ["stat", "errmsg"]
        out.append(f"- `call {name}({', '.join(args)})`")
    out += ["", "<!-- functions:end -->"]
    return "\n".join(out)


FORMS_START = "<!-- C number forms: generated -->"
FORMS_END = "<!-- C number forms: end -->"


def sync_forms(page):
    """The names of the C number forms, each with a reason, between two markers of the page."""
    names = re.findall(r"^int32_t (rm_blackhole_\w+)\((.*?)\);", pw.HEADER.read_text(), re.MULTILINE)
    lines = [f"- `{n}`. Reason: the forms of this language come with its own task."
             for n, params in names
             if n.endswith(("_f32", "_ratio", "_i64")) and any(t in params for t in ("float", "rm_ratio", "int64_t"))]
    block = FORMS_START + "\n\nThe number forms of the C library (`_f32`, `_ratio`, `_i64`):\n\n" + "\n".join(lines) \
        + "\n" + FORMS_END
    if FORMS_START in page:
        a = page.index(FORMS_START)
        return page[:a] + block + page[page.index(FORMS_END, a) + len(FORMS_END):]
    return page.replace("\n## Release notes", "\n" + block + "\n\n## Release notes", 1)


def check_forms(found):
    for module in found.values():
        for short, forms in module.items():
            for need in ("plain", "u", "propagate"):
                if need not in forms:
                    sys.exit(f"gen_fortran: {short} has no {need} form")


def sync(path, text, check, label, bad):
    """Compare (check) or write one generated file."""
    if check:
        if not path.is_file() or path.read_text() != text:
            bad.append(label)
    else:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)


def main():
    found = pw.parse_header()
    check_forms(found)
    check = "--check" in sys.argv
    files = {"rmb_kinds.f90": render_kinds(), "rmb_functions.f90": render_functions(found),
             "rmb_dispatch.f90": render_dispatch(found)}
    readme = ROOT / "fortran" / "README.md"
    old = readme.read_text()
    a, b = old.index("<!-- functions:start -->"), old.index("<!-- functions:end -->") + len("<!-- functions:end -->")
    new_readme = old[:a] + render_readme_block(found) + old[b:]
    new_readme = sync_forms(new_readme)
    bad = []
    sync(readme, new_readme, check, "fortran/README.md", bad)
    for name, text in files.items():
        sync(OUT / name, text, check, f"fortran/src/generated/{name}", bad)
    if bad:
        sys.exit("gen_fortran: differs from the generated text: " + ", ".join(bad))
    print(f"gen_fortran: {sum(len(m) for m in found.values())} functions")


main()
