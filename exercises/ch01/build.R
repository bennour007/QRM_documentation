library(exams)
library(tidyverse)

chapter    <- "ch01"
ch_dir     <- file.path("exercises", chapter)
n_versions <- 25
set.seed(2026)

# Questions find the helpers through this option, wherever exams knits them
options(qrm_helpers = normalizePath(file.path(ch_dir, "helpers.R")))

files <- list.files(file.path(ch_dir, "questions"), pattern = "\\.Rmd$", full.names = TRUE)
ids   <- files |> basename() |> str_remove("\\.Rmd$") |> str_replace_all("_", ".")

# 1. Preview: one version of each question in the browser
exams2html(files)

# 2. Export: one Moodle category per question ID, n_versions versions in each
out_dir <- file.path(ch_dir, "output")
dir.create(out_dir, showWarnings = FALSE)
x <- exams2moodle(files, n = n_versions, name = chapter, dir = out_dir,
                  stitle = ids, converter = "pandoc-mathjax")

# 3. Test the versions that were just exported
versions <- imap(x, \(exam, v) map(exam, \(ex) tibble(
  version  = v,
  id       = ex$metainfo$name,
  type     = ex$metainfo$type,
  question = str_c(ex$question, collapse = " "),
  options  = list(ex$questionlist),
  solution = list(ex$metainfo$solution)
)) |> list_rbind()) |>
  list_rbind()

checks <- versions |>
  mutate(
    one_correct      = map2_lgl(type, solution, \(t, s) t != "schoice" || sum(s) == 1),
    options_distinct = map_lgl(options, \(o) is.null(o) || !anyDuplicated(o)),
    num_valid        = map2_lgl(type, solution, \(t, s) t != "num" || (is.finite(s) && s > 0)),
    fingerprint      = str_c(question, map_chr(options, \(o) str_c(sort(o), collapse = "|")))
  ) |>
  group_by(id) |>
  summarise(
    versions         = n(),
    distinct         = n_distinct(fingerprint),
    one_correct      = all(one_correct),
    options_distinct = all(options_distinct),
    num_valid        = all(num_valid)
  )

print(checks)
stopifnot(all(checks$one_correct), all(checks$options_distinct), all(checks$num_valid))