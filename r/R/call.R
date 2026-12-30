# The error condition and the call path shared by the generated functions.

.rmb_kinds <- c(`1` = "NullPointer", `2` = "Internal", `3` = "BadArgument", `4` = "BufferTooSmall",
                `10` = "OutOfRange", `11` = "NotFinite", `20` = "BadStdDev", `21` = "BadCorrelation",
                `22` = "Unavailable", `30` = "UnknownKey", `31` = "UnknownSet", `32` = "BadNumber",
                `33` = "OutOfRange", `34` = "NegativeStdDev", `35` = "BadSyntax", `36` = "TooDeep",
                `37` = "DuplicateKey", `38` = "DuplicateSection", `39` = "NotSupported")

# Signals a condition of class ricemath_blackhole_error with kind, argument and reason.
.rmb_stop <- function(kind, argument, reason, index = NA_integer_, line = 0L, call = NULL) {
  where <- if (!is.na(index)) sprintf(" (element %d)", index) else ""
  arg <- if (nzchar(argument)) sprintf(" (%s)", argument) else ""
  stop(structure(class = c("ricemath_blackhole_error", "error", "condition"),
                 list(message = sprintf("%s: %s%s%s", kind, reason, arg, where), call = call,
                      kind = kind, argument = argument, reason = reason, index = index, line = line)))
}

.rmb_check <- function(res, call = NULL) {
  if (inherits(res, "rmb_failure")) {
    kind <- .rmb_kinds[as.character(res$status)]
    if (is.na(kind)) kind <- paste0("Status", res$status)
    .rmb_stop(unname(kind), res$argument, res$reason, if (res$index > 0L) res$index else NA_integer_,
              res$line, call = call)
  }
  res
}

.rmb_numeric <- function(x, name) {
  if (!is.numeric(x) && !is.logical(x)) {
    .rmb_stop("BadArgument", name, "must be a numeric vector")
  }
  as.numeric(x)
}

.rmb_call <- function(name, args, std_dev, settings, mode = NULL) {
  call <- sys.call(-1)
  s <- .rmb_resolve(settings)
  args <- Map(.rmb_numeric, args, names(args))
  if (!is.null(mode)) {
    if (!is.character(mode) || length(mode) != 1L || is.na(mode)) {
      .rmb_stop("BadArgument", "mode_key", "must be one text", call = call)
    }
  }
  lens <- lengths(args)
  n <- if (any(lens == 0L)) 0L else max(lens)
  bad <- names(args)[lens != 1L & lens != n & lens != 0L]
  if (length(bad) > 0L) {
    .rmb_stop("BadArgument", bad[[1L]], "must have length 1 or the length of the longest argument", call = call)
  }
  sds <- NULL
  if (!is.null(std_dev)) {
    if (!is.list(std_dev)) {
      if (length(args) != 1L) {
        .rmb_stop("BadArgument", "std_dev", "must be a named list when the function has more than one argument",
                  call = call)
      }
      std_dev <- stats::setNames(list(std_dev), names(args))
    }
    unknown <- setdiff(names(std_dev), names(args))
    if (length(unknown) > 0L || (length(std_dev) > 0L && is.null(names(std_dev)))) {
      .rmb_stop("BadArgument", "std_dev", "must name only arguments of the function", call = call)
    }
    sds <- lapply(names(args), function(a) {
      v <- if (is.null(std_dev[[a]])) 0 else .rmb_numeric(std_dev[[a]], paste0("std_dev$", a))
      if (length(v) != 1L && length(v) != n) {
        .rmb_stop("BadArgument", "std_dev", "must have length 1 or the length of the arguments", call = call)
      }
      v
    })
  }
  res <- .rmb_check(.Call(rmb_call, name, s, mode, unname(args), sds), call)
  if (is.null(sds)) {
    res
  } else {
    data.frame(value = res[[1L]], std_dev = res[[2L]], warning = res[[3L]], stringsAsFactors = FALSE)
  }
}
