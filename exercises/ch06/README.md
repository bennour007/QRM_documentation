# Chapter 6 exercises: how they are generated

Specification: `chapters/ch06.qmd` (Testing Hypotheses, 34 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch06/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch06/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 06.01, 06.04, 06.05, 06.13, 06.15, 06.25, 06.27, 06.28, 06.29, 06.32, 06.34 |
| A-SC-variant | 06.10, 06.31 |
| A-MC | 06.11, 06.20, 06.24, 06.30 |
| B-fixed | 06.03, 06.08, 06.09, 06.26 |
| B-subset | 06.02 |
| Case-study | 06.21, 06.33 |
| C-NUM | 06.06, 06.16, 06.19, 06.22, 06.23 |
| C-SC | 06.07, 06.12, 06.14, 06.17, 06.18 |

Totals: 25 SC, 4 MC, 5 NUM.

## Deviations from the specification

- **06.02**: the stem reads "Let $s$ be the [statistic]" (added "the") and each option shows the pair as "$H_0: ...$, $H_A: ...$" on one line, because the bare statistic phrases read ungrammatically without the article.
- **06.06**: the spec gives no ranges, so I added a scale per variable (price: c in 50-200, one decimal, SE 0.5-5.0; rating: c in {3, 3.5, 4}, two decimals, SE 0.02-0.30; growth rate: c in 1-5, one decimal, SE 0.1-2.0), and the difference context fills [x] with the same three variables (price, rating, growth rate), using c = 0.
- **06.07**: |t| is drawn from 2.21-4.00 (reject) or 0.01-1.79 (do not reject), leaving out 0.00 so a negative version never shows "-0.00".
- **06.09**: the four options are shuffled (exshuffle: TRUE), because they are statements rather than ordered categories, and otherwise the key would always be in the first or second position.
- **06.14**: the context fragments are capitalized ("Bankruptcy of young vs old firms.") because they open the stem.
- **06.17**: the stem shows the context as "[label]: let $s$ be [statistic]. You test $H_0$ against $H_A$ at the 5% level of significance.", and I added ranges for $\hat{s}$ (ad: +/-0.00001 to 0.00009, five decimals; losses: +/-0.001 to 0.009, three decimals), shown with an explicit sign; p has three decimals in types 1 and 3 and two in type 2.
- **06.18**: The spec gives no statistic list or ranges, so two statistics come from the worked examples (online minus offline price difference in dollars: s in [-0.40, 0.40], SE in [0.05, 0.20], v in {-0.5, -0.4, ..., 0.5}; share of days with a 5%+ loss in percent: s in [0.30, 1.50], SE in [0.05, 0.30], v in {0.5, 1, 1.5, 2}), with the added constraint that the share CI stays above zero.
- **06.22**: The template has no slot for the context, so it is inserted as "one for each of m [context]", and versions where m times alpha sits exactly half-way at one decimal (e.g. 11 at 5%) are redrawn.
- **06.26**: The practice is a full sentence, so it opens the stem with its capital and full stop kept rather than being lower-cased as a fragment.
