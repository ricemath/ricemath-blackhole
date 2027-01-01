# Each case of spec/config_cases.tsv runs through R; the bits of the settings are those of the Rust call.
unescape <- function(x) {
  x <- gsub("\\n", "\n", x, fixed = TRUE)
  x <- gsub("\\r", "\r", x, fixed = TRUE)
  gsub("\\t", "\t", x, fixed = TRUE)
}

config_cases <- function() {
  rows <- read_tsv_lines(file.path(repo_root(), "spec", "config_cases.tsv"))
  rows[vapply(rows, function(r) !startsWith(r[[1L]], "#") && length(r) >= 4L, TRUE)]
}

run_case <- function(case) {
  s <- ricemathblackhole:::.rmb_default_settings()
  text <- unescape(case[[3L]])
  res <- tryCatch(ricemathblackhole:::.rmb_apply_text(s, text, case[[2L]]),
                  ricemath_blackhole_error = function(e) e)
  list(settings = if (inherits(res, "condition")) s else res$settings, result = res)
}

test_that("each case of spec/config_cases.tsv has the expected result and values", {
  cases <- config_cases()
  expect_gt(length(cases), 30L)
  for (case in cases) {
    out <- run_case(case)
    expect_parts <- strsplit(case[[4L]], " ", fixed = TRUE)[[1L]]
    if (expect_parts[[1L]] == "ok") {
      expect_false(inherits(out$result, "condition"), info = case[[1L]])
      expect_identical(out$result$applied, as.integer(expect_parts[[2L]]), info = case[[1L]])
    } else {
      expect_s3_class(out$result, "ricemath_blackhole_error")
      expect_identical(out$result$kind, expect_parts[[2L]], info = case[[1L]])
      expect_identical(as.integer(out$result$line), as.integer(expect_parts[[3L]]), info = case[[1L]])
    }
    checks <- if (length(case) >= 5L) case[[5L]] else ""
    for (pair in Filter(nzchar, strsplit(checks, ";", fixed = TRUE)[[1L]])) {
      kv <- strsplit(pair, "=", fixed = TRUE)[[1L]]
      nums <- as.numeric(strsplit(kv[[2L]], " ", fixed = TRUE)[[1L]])
      got <- settings_get(out$settings, kv[[1L]])
      expect_equal(unname(got), nums, tolerance = 1e-12, info = paste(case[[1L]], kv[[1L]]))
    }
  }
})

test_that("the settings after each case have the bits of the Rust call", {
  lines <- bits_lines("config")
  by_id <- split(lines, vapply(lines, `[[`, "", 2L))
  for (case in config_cases()) {
    ref <- by_id[[case[[1L]]]][[1L]]
    out <- run_case(case)
    expect_identical(ricemathblackhole:::.rmb_check(.Call(ricemathblackhole:::rmb_settings_fingerprint,
                                                           unclass(out$settings))), ref[[4L]],
                     info = case[[1L]])
    checks <- if (length(ref) >= 5L) ref[[5L]] else ""
    for (pair in Filter(nzchar, strsplit(checks, ";", fixed = TRUE)[[1L]])) {
      kv <- strsplit(pair, "=", fixed = TRUE)[[1L]]
      got <- settings_get(out$settings, kv[[1L]])
      expect_identical(paste(bits_hex(got[[1L]]), bits_hex(got[[2L]])), kv[[2L]], info = paste(case[[1L]], kv[[1L]]))
    }
  }
})

# Given config replay cases, When validated, Then every resulting settings object remains valid and unchanged.
test_that("settings_validate replays the configuration cases without mutation", {
  expect_true(settings_validate())
  expect_true(settings_validate(list()))
  for (case in config_cases()) {
    s <- run_case(case)$settings
    before <- s
    result <- withVisible(settings_validate(s))
    expect_true(result$value, info = case[[1L]])
    expect_false(result$visible)
    expect_identical(s, before)
  }
  err <- tryCatch(settings_validate(1), ricemath_blackhole_error = function(e) e)
  expect_s3_class(err, "ricemath_blackhole_error")
  expect_identical(err$argument, "settings")
})

# Given a nonfinite numeric field, When validated, Then the C validator reports its error without mutation.
test_that("settings_validate rejects a nonfinite field", {
  s <- settings()
  raw <- unclass(s)
  bytes <- writeBin(unname(settings_get(s, "constants.speed_of_light")[[1L]]), raw())
  starts <- seq_len(length(raw) - length(bytes) + 1L)
  positions <- Filter(function(i) identical(raw[i + seq_along(bytes) - 1L], bytes), starts)
  expect_length(positions, 1L)
  raw[positions[[1L]] + seq_along(bytes) - 1L] <- writeBin(NaN, raw())
  bad <- structure(raw, class = class(s))
  before <- bad
  err <- tryCatch(settings_validate(bad), ricemath_blackhole_error = function(e) e)
  expect_s3_class(err, "ricemath_blackhole_error")
  expect_identical(err$kind, "OutOfRange")
  expect_identical(bad, before)
})
