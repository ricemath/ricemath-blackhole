# Settings: a raw vector that holds the block of the C library. R copies it by value.
# The text goes to the parser of the C library. R opens the files and reads the environment.

.rmb_state <- new.env(parent = emptyenv())
.rmb_env_prefix <- "RICEMATH_BLACKHOLE_"

.rmb_wrap <- function(raw) structure(raw, class = "ricemath_blackhole_settings")

.rmb_is_settings <- function(x) inherits(x, "ricemath_blackhole_settings")

.rmb_resolve <- function(settings) {
  if (is.null(settings)) return(.rmb_state$default)
  if (.rmb_is_settings(settings)) return(settings)
  if (is.list(settings)) return(do.call(settings_set, c(list(.rmb_state$default), settings)))
  .rmb_stop("BadArgument", "settings", "must be NULL, a settings object or a named list")
}

.rmb_apply_text <- function(s, text, form) {
  res <- .rmb_check(.Call(rmb_settings_apply, unclass(s), enc2utf8(text), if (form == "yaml") 0L else 1L))
  list(settings = .rmb_wrap(res$settings), applied = res$applied)
}

.rmb_read_file <- function(path) {
  if (!is.character(path) || length(path) != 1L || !file.exists(path)) {
    .rmb_stop("Io", "file", paste("cannot read the file", format(path)))
  }
  text <- readChar(path, file.size(path), useBytes = TRUE)
  Encoding(text) <- "UTF-8"
  text
}

.rmb_default_settings <- function() .rmb_wrap(.rmb_check(.Call(rmb_settings_default)))

.rmb_apply_env <- function(s, environ = NULL) {
  if (is.null(environ)) environ <- Sys.getenv()
  names <- names(environ)[startsWith(names(environ), .rmb_env_prefix)]
  # A value before its _SD, a set before its coefficients.
  names <- names[order(endsWith(names, "_SD"), grepl("__", names, fixed = TRUE), names, method = "radix")]
  for (name in names) {
    res <- tryCatch(.rmb_check(.Call(rmb_settings_apply_env_var, unclass(s), name, enc2utf8(environ[[name]]))),
                    ricemath_blackhole_error = function(e) {
                      .rmb_stop(e$kind, name, e$reason)
                    })
    s <- .rmb_wrap(res$settings)
  }
  s
}

#' Settings of the package
#'
#' `settings()` gives a copy of the settings of the package (the defaults, then the file that
#' `RICEMATH_CONFIG` names, then the variables `RICEMATH_BLACKHOLE_*`, read when the package is loaded).
#' Named arguments replace keys of the copy: a number, or `c(value, std_dev)`.
#' @param ... Keys and values, for example `settings(constants.speed_of_light = 3e8)`.
#' @export
settings <- function(...) {
  s <- .rmb_state$default
  if (length(list(...)) > 0L) s <- settings_set(s, ...)
  s
}

#' @rdname settings
#' @param path File with the YAML text of spec/settings.md.
#' @export
settings_from_file <- function(path) {
  .rmb_apply_text(.rmb_default_settings(), .rmb_read_file(path), "yaml")$settings
}

#' @rdname settings
#' @param environ Named character vector; the default is the process environment.
#' @export
settings_from_env <- function(environ = NULL) {
  .rmb_apply_env(.rmb_default_settings(), environ)
}

#' @rdname settings
#' @param settings A settings object.
#' @export
set_default_settings <- function(settings) {
  if (!.rmb_is_settings(settings)) {
    .rmb_stop("BadArgument", "settings", "must be a settings object")
  }
  .rmb_state$default <- settings
  invisible(settings)
}

#' @rdname settings
#' @export
settings_set <- function(settings, ...) {
  values <- list(...)
  for (key in names(values)) {
    value <- values[[key]]
    settings <- .rmb_wrap(.rmb_check(if (is.character(value)) {
      .Call(rmb_settings_set_named, unclass(settings), key, value)
    } else {
      .Call(rmb_settings_set, unclass(settings), key, as.numeric(value[[1L]]),
            if (length(value) > 1L) as.numeric(value[[2L]]) else 0)
    }))
  }
  settings
}

#' @rdname settings
#' @param key Name of a key, for example `constants.speed_of_light`.
#' @export
settings_get <- function(settings, key) {
  r <- .rmb_check(.Call(rmb_settings_get, unclass(settings), key))
  c(value = r[[1L]], std_dev = r[[2L]])
}

#' @rdname settings
#' @export
settings_yaml <- function(settings = NULL) {
  .rmb_check(.Call(rmb_settings_yaml, unclass(.rmb_resolve(settings))))
}

#' @rdname settings
#' @export
describe_settings <- function(settings = NULL) {
  s <- unclass(.rmb_resolve(settings))
  info <- .Call(rmb_settings_info)
  info$exact <- NULL
  df <- as.data.frame(info, stringsAsFactors = FALSE)
  got <- lapply(df$key, function(k) {
    r <- .Call(rmb_settings_get, s, k)
    if (inherits(r, "rmb_failure")) c(NA_real_, NA_real_) else r
  })
  df$value <- vapply(got, `[`, 0, 1L)
  df$std_dev <- vapply(got, `[`, 0, 2L)
  df[c("key", "value", "std_dev", "unit", "citation", "locator", "text")]
}

#' @export
print.ricemath_blackhole_settings <- function(x, ...) {
  cat(settings_yaml(x))
  invisible(x)
}

#' Validate all settings using the C library.
#' @rdname settings
#' @export
settings_validate <- function(settings = NULL) {
  .rmb_check(.Call(rmb_settings_validate, unclass(.rmb_resolve(settings))))
  invisible(TRUE)
}
