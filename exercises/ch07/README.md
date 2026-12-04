# Chapter 7 exercises: how they are generated

Specification: `chapters/ch07.qmd` (Simple Regression, 39 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch07/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch07/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 07.01, 07.03, 07.05, 07.06, 07.07, 07.10, 07.11, 07.14, 07.17, 07.22, 07.26, 07.28, 07.30, 07.34, 07.35, 07.36, 07.37 |
| A-SC-variant | 07.21 |
| A-MC | 07.19, 07.31 |
| B-fixed | 07.02, 07.04, 07.38 |
| Case-study | 07.08, 07.27, 07.39 |
| C-NUM | 07.09, 07.16, 07.18, 07.20, 07.23, 07.29, 07.32, 07.33 |
| C-SC | 07.24, 07.25 |
| C-SC-forms | 07.12, 07.13, 07.15 |

Totals: 29 SC, 2 MC, 8 NUM.

## Deviations from the specification

- **07.09**: The lower bin edge is drawn from 0 to 10, because the spec gives no range for it.
- **07.09**: Added the constraint that the two bin averages differ, so the key is never a trivial zero.
- **07.09**: "Unequal in half of the versions" is implemented as a coin flip, then two distinct widths from {1, 2, 3, 4} (unequal) or one width used twice (equal).
- **07.12**: Added per-context fill-in phrases (short plural such as "cars", singular with article, "the price is" / "monthly sales are", "their hourly wage" for employees), because the forms cannot be filled grammatically from the table alone.
- **07.12**: "for the one with the higher [x]" is filled with a natural phrase per context ("older one", "larger one", "one further from the center", "one with more years of education", "one with more advertising"), following the worked example's "for the older one".
- **07.12**: The slope is drawn as an integer for cars, apartments and hotels and with one decimal for wages and sales, because the spec gives only ranges and the [1, 3] wage range would give just three integer values.
- **07.13**: The forms use "hotels"/"cars" (and "Every hotel has a price of at least") instead of "observations" for the two named contexts, following the worked example; the generic context keeps "observations" and "$y$"/"$x$" as in the spec.
- **07.13**: The slope-confusion form shows $\lvert\alpha\rvert$ and says "lower" when $\alpha < 0$ (generic context only), instead of "-3 higher".
- **07.13**: The stem shows the units in parentheses as in the spec's contexts ("hotel price (dollars) on distance (miles)", "a generic $y$ on $x$"); all intercepts are integers.
- **07.15**: ranges for alpha and |beta| per context were added (wage 18-35 / 1-6, hotel 80-150 / 5-30, sales 20.0-60.0 / 2.0-15.0, satisfaction 5.0-7.5 / 0.3-1.5, with 0, 0, 1, 1 decimals), because the spec only says "drawn per context".
- **07.15**: group labels were adapted for grammar ("women"/"men", "weekends"/"weekdays", "promotion weeks"/"other weeks", "the trained"/"the untrained") and the causal form uses "Being a woman / a weekend / a promotion week / trained" instead of "Being in [group 1]", which does not read.
- **07.15**: the stem shows the y unit in brackets and the options append the unit to each number (e.g. "25 dollars"), following the spec's worked example rather than the bare template.
- **07.16**: the "realistic ranges for the contexts of 07.15" were set to the same ranges and decimals as in 07.15, and the context labels were restated in the stem, so the question does not depend on 07.15.
- **07.18**: for the intercept variant, an added constraint requires the slope to be exact at two decimals, so a student who rounds the slope before computing the intercept stays within the 0.01 tolerance.
- **07.18**: observations are listed as (x, y) pairs sorted by x.
- **07.20**: decimals were chosen where the spec gives none (hotel: average price and slope integers; wages: average wage and slope one decimal), and the x/y labels "hotel price (dollars)", "distance to the center (miles)", "hourly wage (dollars)", "years of education" were added.
- **07.23**: alpha is drawn as an integer, since the spec gives one decimal only for beta and d.
- **07.24**: the 07.23 parameters (alpha integer in [110, 160], beta in [-20, -8] one decimal, d in [0.1, 4.0] one decimal, p integer in [50, 250]) were restated in the code, as the spec says "As in 07.23".
- **07.25**: the listed distances are drawn as 6-8 distinct values in [0.1, 4.0] (one decimal) and values above the range go up to 2.0 miles beyond the largest, because the spec gives no range; the stem writes "at $x_0 = 5.0$ miles" so that the option "Neither: $x_0$ is a value in the data" has a referent.
- **07.29**: Var[y] and the other variance are drawn as integers, which the spec does not state.
- **07.32**: r is drawn on a 0.1 grid, and s_x and s_y from fixed lists (s_x in {0.5, 1, 1.5, 2, 2.5, 4, 5, 8, 10, 20}, s_y in {2, 5, ..., 100}), because the spec gives no grid or ranges for them.
- **07.32**: "terminating decimal" is implemented as the slope terminating within two decimals (so the slope shown in variant (b) is exact), and s_x != s_y is added so that inverting the ratio gives a different answer.
- **07.38**: the scenario opens the stem as a full sentence, so it is shown as written (capital letter and full stop kept) rather than as a lower-cased fragment.
