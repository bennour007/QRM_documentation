# Chapter 5 exercises: how they are generated

Specification: `chapters/ch05.qmd` (Generalizing from Data, 29 questions). One R/exams exercise file per question. **Status: not yet run.**

## Logic

Each question is one **template**, set by its pattern and type (difficulty changes the content, not the code), filled with the specification's content word for word. Only pattern C (generated data) has code of its own, so those files are reviewed first. The templates and conventions are described in `exercises/ch03/README.md`; two more are used from chapter 4 on:

- **C-SC-forms:** generated numbers; each option is the result of a named mistake, computed from the shown numbers and kept distinct.
- **Case-study:** a fixed setting from the book shown in every version, then statements as in A-SC or A-MC.

Each file names its template on the first line of its setup chunk (`# Template: ...`).

## Layout

```
exercises/ch05/
  README.md   helpers.R   build.R   questions/   output/
```

Run from the repository root: `source("exercises/ch05/build.R")`.

## Mapping

| Template | Questions |
|:--|:--|
| A-SC | 05.01, 05.03, 05.05, 05.06, 05.10, 05.11, 05.14, 05.17, 05.21, 05.25 |
| A-SC-variant | 05.07, 05.13, 05.27 |
| A-MC | 05.08, 05.15, 05.16, 05.24, 05.28 |
| B-fixed | 05.02, 05.04, 05.22, 05.23 |
| Case-study | 05.26 |
| C-NUM | 05.09, 05.12, 05.18, 05.20, 05.29 |
| C-SC | 05.19 |

Totals: 19 SC, 5 MC, 5 NUM.

## Deviations from the specification

- **05.02**: en dashes in "2006–2016" and "2000–2001" replaced by ASCII hyphens, to keep generated text plain ASCII (brief rule 8).
- **05.04**: en dashes in "2000–2018", "1990–2020" and "2006–2016" replaced by ASCII hyphens (plain ASCII); the dataset is inserted as a lower-cased fragment in italics, as the template shows it.
- **05.04**: coded as B-fixed, but the 4 options are shuffled (exshuffle: TRUE), because each dataset's options are unordered statements, not ordered categories.
- **05.09**: added the constraint that n2 must be a whole number, which drops the pair n1 = 250 with factor 1/4 (n2 = 62.5); SE1 is drawn with two decimals, which the spec does not state.
- **05.12**: estimates and SEs in both contexts are drawn and shown with two decimals, which the spec does not state; the stem says "The estimated correlation coefficient / average price" (article of the context dropped).
- **05.13**: the spec gives no question line, so the stem shows the context in italics followed by "Which interpretation of this confidence interval is correct?" (added wording); coded as A-SC-variant since the context decides the correct statements.
- **05.18**: $s$ is drawn as an integer in [1, 100], because the spec gives only the interval and the worked example uses an integer.
- **05.19**: added ranges the spec does not give ($n \in \{100, 400, 900, 1600\}$; $s$ an integer in [20, 150] for hotel price, one decimal in [0.2, 1.5] for management score), required $n_A \neq n_B$, and read "differ by at least 20%" as larger SE $\geq 1.2 \times$ smaller SE, so the comparison is always well defined.
- **05.20**: added a threshold pool (2%, 3%, 4%, 5%) for *[threshold]*, which the spec leaves unfilled, and a constraint that the lower bound stays above zero, so the CI of a proportion never goes negative.
- **05.29**: $SE_1$ is drawn from 0.2 to 5.0 with one decimal, because the stem shows it but the spec gives no range.
