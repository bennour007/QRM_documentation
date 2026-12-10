# scrom/: chapter summaries for Moodle (SCORM 1.2)

One Quarto Reveal.js presentation per chapter: short topic summaries followed by ungraded interactive self-check questions, packaged as SCORM 1.2 zip files for Moodle.

## Directory layout

```text
scrom/
├── _quarto.yml          # Quarto project config (revealjs, self-check filter, slide backgrounds)
├── build.R              # Checks questions, renders chapters, packages SCORM 1.2 zips
├── ch01.qmd … ch10.qmd  # Chapter 1–10 slides
├── questions/
│   └── ch01.yml … ch10.yml  # Chapter 1–10 self-check questions (fixed versions from chapters/chNN.qmd)
├── assets/
│   ├── selfcheck.lua    # Quarto filter: expands placeholders and injects UI/summary
│   ├── selfcheck.js     # Interactive question cards, progress pill, results slide
│   └── scorm.js         # SCORM 1.2 bridge (completion, resume, saved answers)
├── theme/
│   └── brand.scss       # Visual identity (colours, fonts, slide & card styling)
├── _render/             # Rendered HTML previews (generated, git-ignored)
└── dist/                # SCORM 1.2 packages: chNN_scorm.zip (generated, git-ignored)
```

## Editing slides and self-check questions

### Slide conventions

- Use `# A. Topic` for full-screen section divider slides and `## A. Title` for content slides.
- Put `::: {.roadmap}` around a bullet list on the opening overview slide to render topic cards.
- Put lecture slide references in speaker notes (`::: notes` … `:::`).
- End the deck with a `## How did you do?` slide containing an empty `::: {.selfcheck-summary}` block to show the chapter results summary.

### Self-check placeholders

In `chNN.qmd`, insert a placeholder that references a question ID from `questions/chNN.yml`:

```markdown
## A. Self-check (1/3)

::: {.selfcheck qid="01.07.Medium"}
Self-check **01.07.Medium**: identify the data structure.
:::
```

Do not copy the question text into the `.qmd` file—`assets/selfcheck.lua` pulls it from `questions/chNN.yml` during rendering. To swap a question, change the `qid` attribute to another ID from `questions/chNN.yml`.

### Question bank format (`questions/chNN.yml`)

Each entry is keyed by its ID (matching `chapters/chNN.qmd`, the source question bank) and supports Markdown, `**bold**`, `*italic*`, `` `code` ``, and `$math$` (use `|` for multi-line text or tables).

Common fields: `title` (short label for the results slide), `type` (`sc`, `mc`, or `num`), `question`, and `feedback` (shown after answering).

- **Single choice (`type: sc`, default):** `options` list with **exactly 1** `correct: true`:

  ```yaml
  01.07.Medium:
    title: Identify the data structure
    type: sc
    question: >-
      A data table contains the quarterly sales of 200 stores over three years.
      What is the structure of this data?
    options:
      - text: Cross-sectional (xsec) data
      - text: Time series (tseries) data
      - text: Multi-dimensional / panel (xt) data
        correct: true
    feedback: >-
      xt (panel) data observe **many units many times**.
  ```

- **Multiple choice / select all that apply (`type: mc`):** `options` list with **at least 1** `correct: true`:

  ```yaml
  01.35.Medium:
    title: Features of Big Data
    type: mc
    question: Which of the following are common features of Big Data?
    options:
      - text: Automatic and continuous collection, e.g. by apps and sensors.
        correct: true
      - text: Always representative because it is large.
      - text: Usually collected for purposes other than your analysis.
        correct: true
    feedback: >-
      Big Data are massive, continuous, and collected for other purposes,
      but size alone does not make them representative.
  ```

- **Numeric (`type: num`):** numeric `answer`, plus optional `tolerance` (default `0`) and `unit`:

  ```yaml
  01.17.Medium:
    title: Coverage in percent
    type: num
    question: >-
      The analysis targets 5,400 firms and the data contains 4,230.
      What is the coverage in percent? Round to one decimal.
    answer: 78.3
    tolerance: 0.1
    unit: "%"
    feedback: >-
      $100 \times 4230 / 5400 = 78.3$%.
  ```

## Customizing colours, fonts, and logo

- **Colours and fonts:** Edit the variables at the top of `scrom/theme/brand.scss` (under `/*-- scss:defaults --*/`):
  - `$brand-primary`, `$brand-accent`, `$brand-ink`, `$brand-muted`, `$brand-surface`, `$brand-line`, `$brand-good`, `$brand-bad`, `$brand-info`.
  - `$font-family-sans-serif` and `$presentation-heading-font` (system fonts are used so slides work offline without external requests).
- **Keep `_quarto.yml` in sync:** If you change `$brand-primary` or `$brand-surface` in `brand.scss`, also update the matching full-screen background colours in `scrom/_quarto.yml`:
  - `section-background` and `title-slide-attributes.data-background-color` (match `$brand-primary`, currently `#1e3a5f`).
  - `check-background` (match `$brand-surface`, currently `#eef2f7`).
- **Logo and footer:** Place your logo file in `scrom/theme/` (e.g. `theme/logo.png`), then uncomment `logo: theme/logo.png` under `format: revealjs:` in `scrom/_quarto.yml`. Update `footer:` in the same block if needed.

## Building and uploading to Moodle

### Build commands

Requires R (`quarto`, `here`, and `yaml` packages), Quarto, and the `zip` command. Run from the repository root:

```bash
Rscript scrom/build.R               # check, render, and package every chNN.qmd
Rscript scrom/build.R ch01          # build one chapter (or several: ch01 ch02)
Rscript scrom/build.R --check       # validate all self-check questions without rendering
Rscript scrom/build.R --check ch02  # validate a single chapter's questions
```

To preview slides in a browser without packaging, run `quarto render scrom/ch01.qmd` and open `scrom/_render/ch01.html`.

### Uploading to Moodle

Upload `scrom/dist/chNN_scorm.zip` as a **SCORM package** activity in Moodle:

- **Standard:** SCORM 1.2 (`imsmanifest.xml` is generated automatically).
- **Ungraded:** Self-check scores are for student practice only and are not sent to the Moodle gradebook.
- **Completion:** Automatically marked `completed` when the student reaches the last slide.
- **Resume & saved answers:** Current slide position and self-check answers are saved on exit (`suspend`), so students resume where they left off with their previous answers intact.

## Adding a new chapter (`ch03+`)

1. Create `scrom/questions/ch03.yml` with the fixed self-check questions for the chapter (using IDs from `chapters/ch03.qmd`).
2. Create `scrom/ch03.qmd` (copy `scrom/ch01.qmd` or `scrom/ch02.qmd` as a starting point, update `title:`, roadmap, topic slides, `::: {.selfcheck qid="..."}` placeholders, and the ending `::: {.selfcheck-summary}` slide).
3. Validate and build:

   ```bash
   Rscript scrom/build.R --check ch03
   Rscript scrom/build.R ch03
   ```

   This produces `scrom/dist/ch03_scorm.zip` ready for Moodle.
