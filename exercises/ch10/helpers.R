# Shared helpers for the chapter 10 exercises.
# Each question file sources this through getOption("qrm_helpers"), set in build.R.

pacman::p_load(tidyverse, exams)

# Draw one element; safe for length-1 vectors and for lists
# (sample(x, 1) on a single number n would sample from 1:n).
pick <- function(x) x[[sample.int(length(x), 1)]]

# Single choice from a statement pool: one correct statement and k distractors
# (default 3, so 4 options; this matches the version counts in the chapter spec).
# The order is shuffled by exshuffle: TRUE in the question file.
draw_sc <- function(correct, distractors, k = 3) {
  stopifnot(length(distractors) >= k)
  list(
    options  = c(pick(correct), sample(distractors, k)),
    solution = c(TRUE, rep(FALSE, k))
  )
}

# Multiple choice from a statement pool: n_show options, 2 or 3 of them correct.
draw_mc <- function(correct, distractors, n_show = 5, n_correct = 2:3) {
  k <- pick(n_correct)
  stopifnot(length(correct) >= k, length(distractors) >= n_show - k)
  list(
    options  = c(sample(correct, k), sample(distractors, n_show - k)),
    solution = c(rep(TRUE, k), rep(FALSE, n_show - k))
  )
}

# Fixed options (patterns B and C): logical vector marking the one correct option.
mark_correct <- function(options, correct) {
  stopifnot(sum(options == correct) == 1)
  options == correct
}

# Format a number with a fixed number of decimals, for display.
fmt <- function(x, digits = 0) formatC(x, format = "f", digits = digits, big.mark = "")

# Fixed-order subset of categories (template B-subset): the correct option plus
# k others, kept in the order of the full list so the categories read naturally.
draw_subset <- function(options, correct, k = 3) {
  stopifnot(correct %in% options)
  keep <- c(correct, sample(setdiff(options, correct), k))
  shown <- options[options %in% keep]
  list(options = shown, solution = shown == correct)
}

# TRUE if x sits exactly half-way at the given number of decimals (e.g. 2.125 at 2),
# where rounding could put the key on the edge of the tolerance; redraw if so.
on_half <- function(x, digits) {
  scaled <- abs(x) * 10^digits
  abs(scaled - floor(scaled) - 0.5) < 1e-9
}

# A small data frame as a markdown table, for use in a chunk with results = "asis".
md_table <- function(df) cat(knitr::kable(df, format = "pipe"), sep = "\n")
