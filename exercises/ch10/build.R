# Build the chapter 10 Moodle question bank.
# Run from the repository root: source("exercises/ch10/build.R")

pacman::p_load(tidyverse, exams)

chapter    <- "ch10"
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

# MC scoring is still an open decision (issue #2); this is a placeholder:
# partial credit, wrong ticks cancel right ones, no negative total.
x <- exams2moodle(
  files,
  n         = n_versions,
  name      = chapter,
  dir       = out_dir,
  stitle    = ids,
  converter = "pandoc-mathjax",
  mchoice   = list(eval = exams_eval(partial = TRUE, negative = FALSE, rule = "false2"))
)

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
    # single choice: exactly one correct option
    one_correct      = map2_lgl(type, solution, \(t, s) t != "schoice" || sum(s) == 1),
    # multiple choice: 2 or 3 of 5 correct
    mc_count         = map2_lgl(type, solution, \(t, s) t != "mchoice" || sum(s) %in% 2:3),
    options_distinct = map_lgl(options, \(o) is.null(o) || !anyDuplicated(o)),
    num_valid        = map2_lgl(type, solution, \(t, s) t != "num" || all(is.finite(s))),
    fingerprint      = str_c(question, map_chr(options, \(o) str_c(sort(o), collapse = "|")))
  ) |>
  group_by(id) |>
  summarise(
    versions         = n(),
    distinct         = n_distinct(fingerprint),
    one_correct      = all(one_correct),
    mc_count         = all(mc_count),
    options_distinct = all(options_distinct),
    num_valid        = all(num_valid)
  )

print(checks, n = Inf)
stopifnot(
  all(checks$one_correct), all(checks$mc_count),
  all(checks$options_distinct), all(checks$num_valid)
)
