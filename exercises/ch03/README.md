# Chapter 3 exercises: how they are generated

The specification is `chapters/ch03.qmd` (49 questions). This folder turns each question into one R/exams exercise file for Moodle. **Status: not yet run.**

## The logic in one paragraph

Each question is one **template** filled with the content from the specification. The template is set by the question's pattern and type, not by its difficulty: difficulty changes the wording, not the code. The template fixes how a version is drawn, how the options are assembled, and how the answer is computed. The content (stems, statements, scenarios, parameter ranges, feedback) is copied word for word from the specification. Only pattern C (generated data) needs code of its own, so those files are the ones to review first.

## Layout

```
exercises/ch03/
  README.md      # this file
  helpers.R      # shared functions used by every question
  build.R        # preview, export to Moodle XML, check the versions
  questions/     # one .Rmd per question: 03_01_Easy.Rmd ... 03_49_Easy.Rmd
  output/        # ch03.xml (written by build.R)
```

Run from the repository root: `source("exercises/ch03/build.R")`.

## Templates

| Template | What one version is | Helper | Shuffle |
|:--|:--|:--|:--|
| **A-SC** | 1 correct statement + 3 distractors from the pools | `draw_sc()` | yes |
| **A-SC-variant** | Draw the question variant first; it decides which statements are correct | `draw_sc()` | yes |
| **A-MC** | 5 statements shown, 2 or 3 correct | `draw_mc()` | yes |
| **B-fixed** | One scenario drawn; fixed categories in the specification's order | `mark_correct()` | no |
| **B-subset** | One scenario drawn; the correct category + 3 others, kept in list order | `draw_subset()` | no |
| **C-NUM** | Draw parameters, enforce constraints, compute the answer from the numbers shown | `fmt()`, `on_half()` | – |
| **C-SC** | Generated numbers; the correct option follows from them by a rule | `mark_correct()` | no, unless the spec's options are unordered |

Every file has the same three parts:

1. a setup chunk that sources `helpers.R` and draws one version;
2. `Question` and `Solution` (the specification's feedback, plus a "Here:" line with this version's numbers for pattern C);
3. `Meta-information`: `exname` = the ID, `extype`, `exsolution`, `extol` (NUM), `exshuffle`.

## Conventions (the same in every chapter)

- Single choice shows **4 options**; multiple choice shows **5, with 2–3 correct**. These match the version counts in the specification.
- Ordered categories (scales, fixed classifications) are **not shuffled**; statement pools are.
- Pattern C: **compute the answer from the rounded numbers the student sees**. Redraw when the key would sit exactly half-way at the asked decimals (`on_half()`), so it never lands on the tolerance edge.
- Constraints are coded as `repeat { draw; if (ok) break }`, with ranges that make the loop succeed quickly.
- Scenario text is inserted as a fragment: drop the final full stop, and lower-case the first letter unless it starts an acronym.
- No stem refers to another question.
- Comments go on their own lines; `pick()` replaces `sample(x, 1)`.
- 25 versions per question in the export (`build.R`); smaller pools repeat, which is accepted.

## Chapter 3 mapping

| Template | Questions |
|:--|:--|
| A-SC | 03.01, 03.05, 03.11, 03.12, 03.20, 03.24, 03.29, 03.35, 03.37, 03.39, 03.43 |
| A-SC-variant | 03.03, 03.06, 03.07, 03.17, 03.42 (with a fixed Setting block) |
| A-MC | 03.02, 03.10, 03.15, 03.21, 03.32, 03.41, 03.45, 03.47, 03.49 |
| B-fixed | 03.13, 03.14 (with contexts), 03.30, 03.38, 03.40 |
| B-subset | 03.44 |
| C-NUM | 03.04, 03.09, 03.16, 03.18, 03.19, 03.22, 03.23, 03.25, 03.27, 03.33, 03.36, 03.46, 03.48 |
| C-SC | 03.08, 03.26, 03.28, 03.31, 03.34 |

Totals: 27 SC, 9 MC, 13 NUM, as in the specification.

## Deviations from the specification

- **03.09** says "using a frequency table as in 03.08". Moodle draws questions independently, so 03.09 generates and shows its own frequency table (same construction as 03.08).

Any other deviation is listed in the PR description.

## Review order

1. The 18 pattern C files: the generator, the constraints, rounding, and the "Here:" line.
2. The B files: scenario fragments read correctly in the stem.
3. A files: only the mechanics (pools are copied verbatim).
