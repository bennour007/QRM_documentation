# Chapter 10 exercises: how they are generated

Specification: `chapters/ch10.qmd` (Multiple Linear Regression, 35 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch10/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch10/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 10.01, 10.02, 10.05, 10.13, 10.15, 10.16, 10.17, 10.20, 10.23, 10.26, 10.30, 10.32, 10.35 |
| A-MC | 10.11, 10.31 |
| B-fixed | 10.27 |
| Case-study | 10.10, 10.19, 10.24, 10.28, 10.29, 10.34 |
| C-NUM | 10.06, 10.09, 10.12, 10.14, 10.18, 10.22 |
| C-SC | 10.07, 10.33 |
| C-SC-forms | 10.03, 10.04, 10.08, 10.21, 10.25 |

Totals: 27 SC, 2 MC, 6 NUM.

## Deviations from the specification

- **10.03**: filled the placeholders with my own labels (others: "distance and rating" / "distance and number of stars" / "rating and number of stars"; comparisons: "one more star" / "one more rating point" / "one more mile of distance"; causal: "number of stars ... one star", "rating ... one point", "distance ... one mile"), because the spec gives only the stars wording in its worked example.
- **10.03**: b is drawn on a 0.01 grid and shown with two decimals (percent as an integer, dollars with two decimals), because the spec gives ranges but no precision.
- **10.04**: the other variable for distance is written "number of daily passengers", and both coefficients are drawn on a 0.01 grid and shown in the equation (b_p as "- |b_p|"), because the spec gives no wording or precision.
- **10.06**: beta_1 and beta_2 are drawn with one decimal and delta with two, beta_2 and delta are required to be non-zero, and in variant (b) the simple slope is computed as beta_1 + delta*beta_2 rounded to two decimals, because the spec gives no precision and a zero would make the question trivial.
- **10.06**: the stem starts with "Consider the regression of [y] on [x1] ($x_1$) and [x2] ($x_2$)." to insert the context, and the variant wording is filled with values ("are given" replaced by the numbers), because the spec lists contexts without a sentence for them.
- **10.07**: the [Context] sentences are written by me ("Let y be sales, $x_1$ own price and $x_2$ competitor price"; "Let y be ln wage, $x_1$ a female dummy and $x_2$ age"; "Let y be hotel price, $x_1$ distance to the center and $x_2$ hotel quality"), because the spec only names the three contexts.
- **10.08**: b_l is drawn in [0.01, 0.30] on a 0.01 grid (and b_s on a 0.01 grid), because the spec only says b_l is positive and at least 0.03 away from b_s.
- **10.09**: restated the setting of 10.08 (cross-section of cars advertised online, log price on a dealer dummy) in place of "Continuing 10.08", because stems must be self-contained.
- **10.09**: coefficients are drawn on a 0.01 grid, because the spec gives ranges but no precision.
- **10.12**: s_e and s_x are drawn with one decimal, and R_1^2 is shown with two decimals ("0.00" for zero), because the spec gives ranges but no precision.
- **10.09**: the spec feedback says dealer cars "are younger", which is wrong in versions where they are older; the mechanism sentence now follows the direction of the version (reviewer fix).
- **10.14**: only the two contexts the spec names (stars, female) are used, since "others in similar ranges" gives no further variables or ranges.
- **10.14**: the coefficient and SE are drawn with three decimals within the spec's ranges, because the spec does not give their precision.
- **10.14**: added the constraint that the asked bound is at least 0.01 in absolute value, so the key never shows as 0.00 or -0.00.
- **10.18**: one of the three parts (a), (b), (c) is drawn per version, because a NUM question has a single answer.
- **10.18**: graduate degree uses MA (reference), professional and PhD; region and firm size group keep the generic labels category A, B, C, since the spec gives no category names for them; the stem names the variable ("a qualitative variable, region (category A is the reference)").
- **10.18**: added the constraints b_B != b_C and b_C != 0, so no key is zero.
- **10.19**: the Setting line and table are printed in the stem as given, with the table built through md_table().
- **10.21**: the spec gives no parameter ranges, so per-context ranges were added (cigarettes: beta_0 in 30-80, other betas +/-2 to 20; ln wage: beta_0 in 2.50-3.50, other betas +/-0.01 to 0.30; weekly sales: beta_0 in 200-800, other betas +/-10 to 150), with beta_1 to beta_3 non-zero and all four group averages positive.
- **10.21**: "mostly (1,1)" is implemented as (1,1) with probability 1/2 and each other cell 1/6.
- **10.21**: the stem states the context as "where y is [y], and D_1 ([label]) and D_2 ([label]) are binary" and lists the coefficient values, filling in the template's "With beta_0 ... given".
- **10.21**: the correct form is removed from the pool of wrong sums when the cell is (1,0) or (0,1), since beta_0 + beta_1 and beta_0 + beta_2 are then correct.
- **10.22**: one of the two parts (a), (b) is drawn per version, because a NUM question has a single answer.
- **10.22**: the coefficients are drawn with three decimals (as in the worked example), and beta_0 is not shown because the spec gives no value and neither part needs it.
- **10.25**: The stem restates the airline regression of 10.04 (ln price on distance in thousand miles and passengers in thousand per day, most popular US routes in 2018) instead of referring to 10.04, so the question is self-contained.
- **10.25**: Added a range for the SE (0.001 to 0.008, three decimals) and drew the coefficient at three decimals, because the spec gives no SE range or precision.
- **10.25**: The feedback's second sentence ("Here we cannot reject ... strongly related to price") is shown only in versions where the interaction is not significant, because it is false in the significant versions; its en dash became a hyphen (ASCII in generated text).
- **10.27**: Each scenario is split by code into x, y and z to fill the template "We want the effect of [x] on [y]. Should we condition on [z]?", with the first letter of x lower-cased and the final full stop dropped.
- **10.28**, **10.29**, **10.34**: The "Setting (shown in every version)" block is printed at the start of the stem, followed by the spec's question.
- **10.33**: Values are drawn at two decimals ($\hat{y}$ in hundredths, |d| in hundredths), since the spec gives no precision.
