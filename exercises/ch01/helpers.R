library(tidyverse)
library(exams)

# Draw one element; safe for vectors of length 1 and for lists
pick <- function(x) x[[sample.int(length(x), 1)]]

# Pattern A, single choice: one correct statement plus k distractors
# (the order is shuffled by exshuffle in the exercise)
draw_sc <- function(correct, distractors, k = 4) {
  list(
    options  = c(pick(correct), sample(distractors, k)),
    solution = c(TRUE, rep(FALSE, k))
  )
}

# Year spans for xt questions. Balanced: all units share one span.
# Unbalanced: redraw until at least two spans differ.
draw_spans <- function(n_units, balanced, from = 2005, to = 2020, min_years = 3) {
  one_span <- function() {
    first <- pick(from:(to - min_years + 1))
    tibble(first = first, last = pick((first + min_years - 1):to))
  }
  repeat {
    spans <- if (balanced) {
      one_span()[rep(1, n_units), ]
    } else {
      map(seq_len(n_units), \(i) one_span()) |> list_rbind()
    }
    if (balanced || n_distinct(spans$first, spans$last) > 1) break
  }
  spans |>
    mutate(unit = LETTERS[seq_len(n_units)], years = last - first + 1, .before = 1)
}

# Spans as a markdown list, for use in a chunk with results = "asis"
spans_md <- function(spans, label) {
  cat("\n", str_glue("- {label} {spans$unit}: {spans$first}-{spans$last}"), "\n", sep = "\n")
}