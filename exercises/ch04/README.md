# Chapter 4 exercises: how they are generated

Specification: `chapters/ch04.qmd` (Comparison and Correlation, 42 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch04/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch04/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 04.01, 04.04, 04.05, 04.11, 04.13, 04.15, 04.16, 04.17, 04.18, 04.19, 04.20, 04.22, 04.31, 04.32, 04.35, 04.37, 04.39, 04.41 |
| A-SC-variant | 04.23, 04.29 |
| A-MC | 04.24, 04.30, 04.42 |
| B-fixed | 04.02, 04.03, 04.10, 04.25, 04.33, 04.34, 04.38 |
| Case-study | 04.40 |
| C-NUM | 04.06, 04.07, 04.08, 04.12, 04.14, 04.26, 04.27, 04.36 |
| C-SC | 04.09, 04.21, 04.28 |

Totals: 31 SC, 3 MC, 8 NUM.

## Deviations from the specification

- **04.02**: the question is shown in italics with its first capital letter and question mark kept (it is a quoted full question, not a fragment), and the options are built per scenario and shuffled under the B-fixed label because no template name covers scenario-built options.
- **04.03**: the template's full stop after *[Question]* is dropped because each scenario already ends with a question mark; the answer "[Causal]" maps to the fixed option "Causal analysis".
- **04.10**: the en dash in "100–199" is written as an ASCII hyphen (plain ASCII in generated text).
- **04.08**: p_A and p_B are drawn in steps of 0.05 and p_AB from 0.05 upward in steps of 0.05, because the spec gives only ranges.
- **04.09**: p_AB is drawn in hundredths and kept at least max(0.01, p_A + p_B - 1), so the three probabilities are consistent (the spec gives no grid and no lower bound); options are shuffled since they are unordered.
- **04.12**: the "Here:" line counts out of 10,000 athletes (not 1000 as in the feedback) so every count is a whole number for all b and f.
- **04.14**: added group labels (size bins 100-199/200-999/1000+, 3/4/5 stars, study groups A/B/C), column headers, shuffled row order, and stem phrases ("firms in the g size bin", "g-star hotels", "study group g") in place of "group [g]", because the spec gives only the context names.
- **04.21**: added three contexts (management score by firm size, from the worked example; hotel price by distance to the city centre and exam score by hours spent studying, from 04.25), each with a plausible range and shown decimals, because the template needs a y and an x but the spec lists none.
- **04.21**: added generator ranges not in the spec (increasing/decreasing: total change 15-40% of the start; U-shaped: each end 15-40% above the minimum; flat: means drawn within 1.5% of a level), and read "5% of the range" as 5% of the max-min of the pattern's bin means, capped at 0.4 of a step so the pattern survives noise.
- **04.21**: added constraints that increasing/decreasing means are strictly monotone, U-shaped means strictly fall to a unique minimum and then strictly rise, and flat means are not monotone, so a small flat pattern (e.g. three bins) cannot look like a trend.
- **04.26**: added the constraint that neither x nor y is constant, to avoid a trivial zero covariance.
- **04.27**: added three contexts (firm size and management score, from the worked example; hours studying and exam score; distance to the city centre and hotel price) with ranges for the two standard deviations, and the rule for whether c is shown as a whole number or with one decimal, because the spec gives none.
- **04.27**: excluded r = 0 from the draw, so the covariance is never zero.
- **04.28**: r is drawn with two decimals, picking one of the three bands first (each equally likely), and r = 0 is shown as 0.00 rather than -0.00.
- **04.29**: the spec names the contexts but not the y and x labels, so I used "hotel price" / "distance to the city centre" and "used-car price" / "car age" (filled into the stem and distractors, first letter capitalised where a sentence starts with y).
- **04.34**: the statement comes after the question as a standalone sentence, so it is shown in quotation marks with its capital letter and full stop kept, not turned into a lower-case fragment.

## Fixes

- **04.14** *(Antigravity / Gemini 4 Neon)*: removed redundant `list(...)` wrappers around `c(...)` in `contexts <- tribble(...)` in `questions/04_14_Easy.Rmd`. `tribble()` already puts non-scalar cells in a list-column, so `list(c(...))` double-nested `levels` and broke `ctx$levels[[1]][seq_len(n_groups)]` / `filter(group == g)` at runtime.
