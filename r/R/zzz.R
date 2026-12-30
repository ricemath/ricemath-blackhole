.onLoad <- function(libname, pkgname) {
  # Defaults, then the file that RICEMATH_CONFIG names, then RICEMATH_BLACKHOLE_*. No folder is searched.
  s <- .rmb_default_settings()
  path <- Sys.getenv("RICEMATH_CONFIG", "")
  if (nzchar(path)) s <- .rmb_apply_text(s, .rmb_read_file(path), "yaml")$settings
  .rmb_state$default <- .rmb_apply_env(s)
}
