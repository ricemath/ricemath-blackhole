# The repository root and the bits file come from the gate (RMB_REPO_ROOT, RMB_BITS_FILE).
repo_root <- function() {
  root <- Sys.getenv("RMB_REPO_ROOT", "")
  if (!nzchar(root)) root <- normalizePath(file.path(testthat::test_path(), "..", "..", ".."))
  root
}

bits_hex <- function(x) paste(rev(as.character(writeBin(as.double(x), raw(), endian = "little"))), collapse = "")

read_tsv_lines <- function(path) strsplit(readLines(path, warn = FALSE), "\t", fixed = TRUE)

# Lines of the bits file written by the Rust calls: key columns, then the bits.
bits_lines <- function(kind) {
  file <- Sys.getenv("RMB_BITS_FILE", "")
  if (!nzchar(file)) skip("RMB_BITS_FILE is not set")
  rows <- read_tsv_lines(file)
  rows[vapply(rows, function(r) r[[1L]] == kind, TRUE)]
}

parse_num <- function(text) {
  switch(text, inf = Inf, `-inf` = -Inf, nan = NaN, as.numeric(text))
}
