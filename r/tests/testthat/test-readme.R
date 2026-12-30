# The user page has the mark and an example whose output is compared.
fenced <- function(text, lang) {
  m <- regmatches(text, regexec(paste0("(?s)```", lang, "\n(.*?)```"), text, perl = TRUE))[[1L]]
  m[[2L]]
}

readme_path <- function() file.path(repo_root(), "r", "README.md")

test_that("r/README.md has the mark and its example gives the shown output", {
  text <- paste(readLines(readme_path(), warn = FALSE), collapse = "\n")
  text <- paste0(text, "\n")
  expect_match(text, "<!-- user-page -->", fixed = TRUE)
  code <- fenced(text, "r")
  want <- fenced(text, "text")
  env <- new.env()
  got <- utils::capture.output(for (e in parse(text = code)) {
    v <- withVisible(eval(e, env))
    if (v$visible) print(v$value)
  })
  expect_identical(paste0(paste(got, collapse = "\n"), "\n"), want)
})
