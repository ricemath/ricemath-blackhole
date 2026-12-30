# Settings: file of RICEMATH_CONFIG, variables RICEMATH_BLACKHOLE_*, no other file.
rscript <- function(code, env = character(), dir = tempdir()) {
  old <- setwd(dir)
  on.exit(setwd(old))
  out <- suppressWarnings(system2(file.path(R.home("bin"), "Rscript"), c("-e", shQuote(code)),
                                  stdout = TRUE, stderr = TRUE, env = env))
  list(out = out, status = attr(out, "status") %||% 0L)
}
`%||%` <- function(a, b) if (is.null(a)) b else a

show <- 'library(ricemathblackhole); cat(settings_get(settings(), "constants.speed_of_light"), "\\n")'

test_that("the defaults are used when no file and no variable is given", {
  res <- rscript(show, env = "RICEMATH_CONFIG=")
  expect_identical(trimws(res$out), "299792458 0")
})

test_that("the package reads the file of RICEMATH_CONFIG and then the variables, and no other file", {
  dir <- tempfile("cfg"); dir.create(dir)
  file <- file.path(dir, "settings.yaml")
  writeLines(c("blackhole:", "  constants.speed_of_light: 3e8"), file)
  res <- rscript(show, env = paste0("RICEMATH_CONFIG=", file), dir = dir)
  expect_identical(trimws(res$out), "3e+08 0")
  res <- rscript(show, env = c(paste0("RICEMATH_CONFIG=", file), "RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT=2e8"),
                 dir = dir)
  expect_identical(trimws(res$out), "2e+08 0")
  # A file in the current folder is never read.
  writeLines(c("blackhole:", "  constants.speed_of_light: 1e8"), file.path(dir, "ricemath.yaml"))
  res <- rscript(show, env = "RICEMATH_CONFIG=", dir = dir)
  expect_identical(trimws(res$out), "299792458 0")
})

test_that("a wrong file or variable stops the load with a kind", {
  res <- rscript(show, env = "RICEMATH_BLACKHOLE_NO_SUCH_KEY=1")
  expect_true(res$status != 0L)
  expect_match(paste(res$out, collapse = "\n"), "UnknownKey")
})

test_that("settings objects: file, environment, yaml, describe and default", {
  file <- tempfile(fileext = ".yaml")
  writeLines(c("blackhole:", "  constants.speed_of_light: 3e8", "  constants.speed_of_light_sd: 1"), file)
  s <- settings_from_file(file)
  expect_equal(unname(settings_get(s, "constants.speed_of_light")), c(3e8, 1))
  e <- settings_from_env(c(RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT = "2e8", OTHER = "x"))
  expect_equal(unname(settings_get(e, "constants.speed_of_light")), c(2e8, 0))
  expect_match(settings_yaml(s), "speed_of_light", fixed = TRUE)
  d <- describe_settings(s)
  expect_true(all(c("key", "value", "std_dev", "unit", "citation") %in% names(d)))
  expect_equal(d$value[d$key == "electron_mean_molecular_weight"], 1)
  t <- settings_set(s, electron_mean_molecular_weight = c(1.2, 0.05))
  expect_equal(describe_settings(t)$std_dev[d$key == "electron_mean_molecular_weight"], 0.05)
  old <- settings()
  on.exit(set_default_settings(old))
  set_default_settings(s)
  expect_identical(settings(), s)
  expect_equal(kerr_gravitational_radius(1), kerr_gravitational_radius(1, settings = s))
  err <- tryCatch(settings_from_file(tempfile()), ricemath_blackhole_error = function(e) e)
  expect_s3_class(err, "ricemath_blackhole_error")
  err <- tryCatch(settings_get(s, "no.such"), ricemath_blackhole_error = function(e) e)
  expect_identical(err$kind, "UnknownKey")
  expect_s3_class(tryCatch(set_default_settings(1), error = function(e) e), "ricemath_blackhole_error")
})
