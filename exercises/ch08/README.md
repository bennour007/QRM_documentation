# Chapter 8 exercises: how they are generated

Specification: `chapters/ch08.qmd` (Complicated Patterns and Messy Data, 39 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch08/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch08/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 08.01, 08.03, 08.05, 08.07, 08.12, 08.15, 08.17, 08.18, 08.21, 08.24, 08.27, 08.28, 08.30, 08.34, 08.36 |
| A-SC-variant | 08.37 |
| A-MC | 08.06, 08.26 |
| B-fixed | 08.02, 08.29, 08.31, 08.32, 08.38 |
| Case-study | 08.14, 08.16, 08.25, 08.35, 08.39 |
| C-NUM | 08.04, 08.13, 08.20, 08.22, 08.23, 08.33 |
| C-SC-forms | 08.08, 08.09, 08.10, 08.11, 08.19 |

Totals: 31 SC, 2 MC, 6 NUM.

## Deviations from the specification

- **08.02**: The en dashes in "price–distance" and "wage–age" are written as ASCII hyphens, because the brief asks for plain ASCII in generated text.
- **08.04**: Variant (a) adds "A negative answer means smaller.", because negative d gives a negative key under the stem's "larger" wording.
- **08.04**: In variant (b), a negative D is written as "|D|% smaller" rather than "D% larger", so the stem does not read "-30% larger".
- **08.08**: The x units are written in the singular ("mile", "employee", "square meter") to fill "one [x unit] higher", and the y name is capitalised where it opens an option sentence.
- **08.09**: The x units are written in the singular and the y name is capitalised at the start of an option, as in 08.08.
- **08.10**: The x units are written in the singular and the y name is capitalised at the start of an option, as in 08.08.
- **08.11**: The spec gives no slope ranges, so the ranges of 08.08-08.10 are used, plus an added level-level range of [-10, 10] with one decimal, non-zero.
- **08.11**: The sentence uses the 08.08 option forms ("Price is 2.5 dollars lower, on average, for hotels with 10% higher distance to the center.") rather than the worked example's free phrasing ("10% farther ... cheaper"), because free phrasing cannot be generated across contexts.
- **08.11**: The option labels use the full x and y names (e.g. "ln(distance to the center)") rather than the worked example's short "ln(distance)".
- **08.12**: The en dashes in "log–level", "level–log" and "log–log" are written as ASCII hyphens inside the R strings, for plain ASCII.
- **08.13**: The spec does not give the decimals of the slopes, so non-zero slopes are drawn with three decimals in (a) and (c) (as in the worked example -0.225) and one decimal in (b) (as in 5.3).
- **08.13**: "A negative answer means lower." from the Parameters is printed in the stem, "1 units" becomes "1 unit", and the variant labels use ASCII hyphens ("Log-level").
- **08.10**: slopes of +-1 are excluded (reviewer fix), so no option reads "1 dollars" or "1 years".
- **08.14**: The empty first header cell of the setting table is a column named " " (a space) in the tribble passed to md_table(), because a tibble cannot have an empty column name.
- **08.19**: Slopes are drawn from one-decimal or integer values in [-3, 6], non-zero (about a third negative), because the spec gives no range.
- **08.19**: A negative slope is filled in as "|b| lower" rather than "-b higher" in the Correct and Cumulative forms, and in the Difference form as "|b2| lower than below k" rather than "-b2 steeper", so the sentences read naturally.
- **08.19**: Added the constraint that beta1 + beta2 is non-zero, so the Cumulative form never says "0 higher".
- **08.19**: The stem shows the values as "$\beta_1 = 2$ below the knot and $\beta_2 = 1$ above it", keeping the symbols next to the filled-in numbers.
- **08.20**: Added ranges the spec does not give: k1 in 5-30, k2 in k1+5 to k1+30, intercept in 0-50, slopes in [-2, 2], x0 an integer (up to k2 + 20 in the third segment), and segment probabilities 0.2/0.4/0.4; neighbouring slopes must differ so the trap gives a different number.
- **08.22**: beta1 has one decimal, beta2 two decimals, and x0 is an integer in 1-20, because the spec says only "a realistic range" and gives no decimals.
- **08.23**: |beta1| is drawn from [0.5, 10] with one decimal and |beta2| from [0.01, 0.5] with two decimals, because the spec gives only the sign rule and the turning-point range.
- **08.29**: the situation keeps its capital first letter (only the final full stop is dropped and re-added), because it opens the stem sentence and some scenarios start with proper nouns (Luxembourg, China).
- **08.31**: the situation keeps its capital first letter (only the final full stop is dropped and re-added), because it opens the stem sentence.
- **08.32**: each scenario is split into the regression and the noisy variable, and the noise clause ("commuting time is noisy", "sales contain random recording errors", "the score has random noise", "GDP is estimated with random noise") is replaced by the template's "[Variable] is/are measured with classical error"; "the score" became "The test score".
- **08.33**: beta* is drawn on a 0.05 grid in [-2, 2] without 0, and V and W are integers with V in 5:50 and W in 1:50 (subject to W/V in [0.1, 1]), since the spec gives no grid or ranges for them.
- **08.33**: the parameter values are written into the variant sentence as "$\beta^* = ...$", "$Var[x^*] = ...$", "$Var[e] = ...$", "$r = ...$", with "Round to two decimals" placed after the variant question.
- **08.38**: the template's italics around [question] are read as placeholder notation and not printed.
