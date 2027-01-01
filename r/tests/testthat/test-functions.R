# Replay of the reference files: the R call gives the bits of the Rust call, and the reference value.
# The columns of the reference files differ by file. The function gives the number of inputs n: the inputs are
# the cells 2 to n + 1 and the value is the first filled cell after them.
reference_rows <- function() {
  out <- list()
  for (path in Sys.glob(file.path(repo_root(), "tests", "data", "*.tsv"))) {
    stem <- sub("\\.tsv$", "", basename(path))
    if (stem == "plain_api") next  # the pins of tests/plain_api.rs
    for (cells in read_tsv_lines(path)) {
      if (cells[[1L]] == "function") next
      id <- cells[[1L]]
      fn <- find_fn(stem, sub(":.*$", "", id))
      if (is.null(fn)) next
      n <- length(setdiff(names(formals(fn)), c("std_dev", "settings", "mode_key")))
      rest <- Filter(nzchar, cells[-seq_len(n + 1L)])
      out[[length(out) + 1L]] <- list(stem = stem, id = id, x = vapply(cells[seq_len(n) + 1L], parse_num, 0),
                                      value = parse_num(rest[[1L]]))
    }
  }
  out
}

find_fn <- function(stem, id) {
  ns <- asNamespace("ricemathblackhole")
  name <- paste0(stem, "_", id)
  if (!exists(name, envir = ns, inherits = FALSE)) {  # a file can hold the functions of other modules
    name <- grep(paste0("^[a-z]+_", id, "$"), getNamespaceExports(ns), value = TRUE)[1L]
    if (is.na(name)) return(NULL)  # a row of a function that the package does not export
  }
  get(name, envir = ns)
}

call_row <- function(row, ...) {
  if (is.null(find_fn(row$stem, sub(":.*$", "", row$id)))) return(NULL)
  if (grepl(":", row$id, fixed = TRUE)) {
    parts <- strsplit(row$id, ":", fixed = TRUE)[[1L]]
    fn <- find_fn(row$stem, parts[[1L]])
    do.call(fn, c(list(parts[[2L]]), as.list(unname(row$x)), list(...)))
  } else {
    fn <- find_fn(row$stem, row$id)
    do.call(fn, c(as.list(unname(row$x)), list(...)))
  }
}

test_that("the reference rows give the reference value", {
  rows <- reference_rows()
  expect_gt(length(rows), 100L)
  checked <- 0L
  for (row in rows) {
    got <- tryCatch(call_row(row), ricemath_blackhole_error = function(e) NULL)
    if (is.null(got)) next  # a row outside the range of the function, or of no exported function
    checked <- checked + 1L
    expect_equal(got, row$value, tolerance = 1e-6, info = paste(row$stem, row$id))
  }
  expect_gt(checked, 0.9 * length(rows))
})

test_that("plain calls have the bits of the Rust calls", {
  lines <- bits_lines("plain")
  expect_gt(length(lines), 100L)
  for (line in lines) {
    row <- list(stem = line[[2L]], id = line[[3L]], x = vapply(Filter(nzchar, line[4:7]), parse_num, 0))
    want <- line[[length(line)]]
    got <- tryCatch(call_row(row), ricemath_blackhole_error = function(e) e)
    if (startsWith(want, "E")) {
      expect_s3_class(got, "ricemath_blackhole_error")
    } else {
      expect_identical(bits_hex(got), want, info = paste(line[2:3], collapse = " "))
    }
  }
})

test_that("uncertain calls have the bits of the Rust calls", {
  lines <- bits_lines("u")
  expect_gt(length(lines), 100L)
  for (line in lines) {
    if (grepl(":", line[[3L]], fixed = TRUE)) next
    x <- vapply(Filter(nzchar, line[4:7]), parse_num, 0)
    row <- list(stem = line[[2L]], id = line[[3L]], x = x)
    fn <- find_fn(row$stem, row$id)
    sd <- stats::setNames(as.list(abs(x) * 0.01), names(formals(fn))[seq_along(x)])
    got <- tryCatch(do.call(fn, c(as.list(unname(x)), list(std_dev = sd))), ricemath_blackhole_error = function(e) e)
    if (identical(line[[length(line)]], "E")) {
      expect_s3_class(got, "ricemath_blackhole_error")
    } else {
      want <- strsplit(line[[length(line)]], " ", fixed = TRUE)[[1L]]
      expect_identical(c(bits_hex(got$value), bits_hex(got$std_dev)), want, info = paste(line[2:3], collapse = " "))
    }
  }
})

test_that("one invalid input for each function gives a ricemath_blackhole_error", {
  fns <- grep("^(kerr|accretion|winds|subgrid|tde|binary|gw|remnant|orbit)_", getNamespaceExports("ricemathblackhole"),
              value = TRUE)
  expect_gt(length(fns), 50L)
  for (name in fns) {
    fn <- get(name, envir = asNamespace("ricemathblackhole"))
    n <- length(setdiff(names(formals(fn)), c("std_dev", "settings", "mode_key")))
    bad <- rep(NaN, n)
    args <- c(if ("mode_key" %in% names(formals(fn))) list("berti06_l2_m2_n0") else list(), as.list(bad))
    err <- tryCatch(do.call(fn, args), ricemath_blackhole_error = function(e) e)
    expect_s3_class(err, "ricemath_blackhole_error")
    expect_true(nzchar(err$kind), info = name)
    expect_true(is.character(err$argument) && is.character(err$reason), info = name)
  }
})

test_that("vectors are recycled and a failing element is named", {
  expect_equal(kerr_isco_radius_rg(c(0, 1)), c(kerr_isco_radius_rg(0), kerr_isco_radius_rg(1)))
  expect_length(kerr_isco_radius_rg(numeric(0)), 0L)
  expect_equal(kerr_gravitational_radius(c(1, 2, 3)), 1:3 * kerr_gravitational_radius(1))
  err <- tryCatch(kerr_isco_radius_rg(c(0, 5)), ricemath_blackhole_error = function(e) e)
  expect_identical(err$index, 2L)
  expect_identical(err$argument, "spin")
  expect_s3_class(tryCatch(kerr_isco_radius_rg("a"), error = function(e) e), "ricemath_blackhole_error")
  expect_s3_class(tryCatch(tde_tidal_radius(c(1, 2), c(1, 2, 3), 1), error = function(e) e), "ricemath_blackhole_error")
})

test_that("std_dev gives an uncertain result and settings change the result", {
  r <- kerr_isco_radius_rg(0.5, std_dev = 0.01)
  expect_s3_class(r, "data.frame")
  expect_named(r, c("value", "std_dev", "warning"))
  expect_equal(r$value, kerr_isco_radius_rg(0.5))
  expect_gt(r$std_dev, 0)
  r0 <- kerr_gravitational_radius(1, std_dev = list(mass_msun = 0))
  expect_equal(r0$std_dev, 0)
  base <- kerr_gravitational_radius(1)
  other <- kerr_gravitational_radius(1, settings = list(constants.speed_of_light = 3e8))
  expect_false(isTRUE(all.equal(base, other)))
  expect_equal(kerr_gravitational_radius(1, settings = settings(constants.speed_of_light = 3e8)), other)
  expect_s3_class(tryCatch(kerr_gravitational_radius(1, std_dev = list(wrong = 1)), error = function(e) e),
                  "ricemath_blackhole_error")
})

# Given reference rows, When called as vectors, Then the seven C batch equivalents replay each row.
test_that("the seven batch equivalents replay reference vectors", {
  groups <- list(
    kerr = c("horizon_radius_rg", "isco_radius_rg", "isco_efficiency", "photon_orbit_radius_rg",
             "orbital_frequency_hz"),
    gw = c("gw_frequency_hz", "strain_amplitude_face_on")
  )
  rows <- reference_rows()
  for (module in names(groups)) {
    for (id in groups[[module]]) {
      selected <- Filter(function(row) row$id == id && !is.null(find_fn(module, id)), rows)
      expect_true(length(selected) > 1L, info = id)
      fn <- find_fn(module, id)
      n <- length(selected[[1L]]$x)
      args <- lapply(seq_len(n), function(i) vapply(selected, function(row) row$x[[i]], 0))
      got <- do.call(fn, args)
      expect_equal(got, vapply(selected, function(row) row$value, 0), tolerance = 1e-6, info = id)
      scalar <- vapply(selected, function(row) do.call(fn, as.list(unname(row$x))), 0)
      expect_identical(got, scalar, info = id)
      expect_length(do.call(fn, lapply(args, function(x) numeric())), 0L)
      args[[1L]][[length(args[[1L]])]] <- NaN
      err <- tryCatch(do.call(fn, args), ricemath_blackhole_error = function(e) e)
      expect_s3_class(err, "ricemath_blackhole_error")
      expect_identical(err$index, length(selected), info = id)
    }
  }
})

# Given changed settings, When passed to vector calls, Then each element matches the explicit scalar call.
test_that("batch frequency and strain equivalents accept explicit settings", {
  speed <- settings_get(settings(), "constants.speed_of_light")[[1L]]
  s <- settings_set(settings(), constants.speed_of_light = speed * 2)
  for (id in c("orbital_frequency_hz", "gw_frequency_hz", "strain_amplitude_face_on")) {
    rows <- Filter(function(row) row$id == id, reference_rows())
    fn <- find_fn(rows[[1L]]$stem, id)
    n <- length(rows[[1L]]$x)
    args <- lapply(seq_len(n), function(i) vapply(rows, function(row) row$x[[i]], 0))
    got <- do.call(fn, c(args, list(settings = s)))
    scalar <- vapply(rows, function(row) do.call(fn, c(as.list(unname(row$x)), list(settings = s))), 0)
    expect_identical(got, scalar, info = id)
  }
})
