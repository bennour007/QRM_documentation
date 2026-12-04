# Chapter 9 exercises: how they are generated

Specification: `chapters/ch09.qmd` (Generalizing Results of a Regression, 34 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch09/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch09/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 09.01, 09.03, 09.06, 09.12, 09.13, 09.17, 09.21, 09.22, 09.27, 09.30, 09.34 |
| A-MC | 09.04, 09.28 |
| B-fixed | 09.02, 09.07, 09.15, 09.18, 09.23 |
| Case-study | 09.10, 09.16, 09.29, 09.31, 09.32 |
| C-NUM | 09.05, 09.09, 09.14, 09.19, 09.25 |
| C-SC | 09.08, 09.20, 09.24, 09.26 |
| C-SC-forms | 09.11, 09.33 |

Totals: 27 SC, 2 MC, 5 NUM.

## Deviations from the specification

- **09.02**: The scenario opens the stem, so it is kept as a full sentence (capital first letter, own full stop) rather than lower-cased as a fragment.
- **09.05**: The spec gives no ranges for $s_e$ and $s_x$, so they are drawn from [0.5, 50] and [0.5, 10] in steps of 0.5, under the spec's constraint 0.010 <= answer <= 5.
- **09.07**: The description opens the stem, so it is kept as a full sentence (capital first letter, own full stop) rather than lower-cased as a fragment.
- **09.09**: The shown decimals are set per context (2 for female, 1 for distance, 3 for age), the three context labels only set the ranges and are not named in the stem (as in the template), and versions where the bound would round to 0.00 are redrawn.
- **09.11**: The occupation is inserted as a readable group phrase ("computer science employees", "market analysts", "accountants", "sales managers") instead of "[occupation] employees", and the Individuals form uses "women in computer science" / "female market analysts" etc. instead of "women in [occupation]", to avoid phrases like "market analysts employees".
- **09.11**: SE is drawn in steps of 0.01 and the CI bounds and percentages are rounded to two decimals / whole percents (the spec gives no step size).
- **09.14**: The spec gives no range for $\bar{x}$, so it is an integer in [40, 80] (keeps $x_j$ positive); $s_e$ has one decimal, $V$ and $x_j$ are integers.
- **09.15**: The question opens the stem and ends with a question mark, so it is inserted as written, without the template's full stop.
- **09.19**: The spec's "realistic ranges" were set as (a) slope +/-[0.010, 0.500] and SE [0.005, 0.100] with three decimals, (b) slope within +/-[0.01, 0.40] of c and SE [0.02, 0.20] with two decimals, with each variant drawn with probability 1/2, because the spec gives no ranges.
- **09.20**: The *[robust]* slot always reads "robust", and the coefficient +/-[0.001, 0.500] and SE [0.005, 0.100] (three decimals) ranges were added, because the spec gives no ranges.
- **09.23**: The situation is shown as a full sentence (capital letter and full stop kept), not lower-cased as a fragment, because it opens the stem as its own sentence.
- **09.24**: The slope size [0.02, 0.40] (two decimals, the same for all three questions) and the p grids (steps 0.001, 0.01, 0.001) were added, because the spec gives only the p ranges.
- **09.24**: The last feedback sentence ("Note that the two-sided test in the case study does not reject, while this one-sided test does") was dropped, because the stem shows no case study and the sentence is false for version types 2 and 3.
- **09.25**: Slopes are shown with two decimals and SEs with three (as in the worked examples), and the "Here:" line shows the SE of the difference with four decimals so that the key is not affected by intermediate rounding.
- **09.26**: Ranges were added (SEs [0.010, 0.050], first slope [-0.400, 0.400], three decimals, CI = b +/- 2 SE), and each version type has a 0.005 margin from its boundaries (no-overlap distance at most 0.15 beyond the boundary), because the spec gives no ranges.
- **09.29**: "30–40" is written "30-40" in the table and in a correct statement (plain ASCII rule), and the significance stars are escaped so markdown shows them as text.
- **09.32**: "Vienna–Amsterdam" is written "Vienna-Amsterdam" in a distractor (plain ASCII rule).
- **09.33**: The seven data descriptions ("hotels in Vienna on a November weekend", etc.) were written from the 09.31 and 09.32 settings, with "2017" only where the spec gives it (November weekday), because the spec lists the columns but not their wording.
- **09.33**: Percentages are rounded to whole numbers (as in the worked example), |b| in the wrong-unit form is shown with two decimals, and the feedback's "here 31 log points" uses this version's value.
- **09.31**: the correct statement "Beyond 2 miles, the slope is close to zero on all dates" is removed (reviewer fix): the setting shown doesn't let students check it; 30 versions remain.
- **09.32**: the correct statement "External validity … weaker across cities than across dates or accommodation types" is removed (reviewer fix): it needs the date table, which this stem doesn't show; 20 versions remain.
