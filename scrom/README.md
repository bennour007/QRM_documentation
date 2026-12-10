# scrom/: chapter summaries for Moodle (SCORM)

One Quarto presentation per chapter: short summary slides per topic, each topic followed by ungraded self-check questions from the question bank.

## Layout

```text
scrom/
├── _quarto.yml      # own Quarto project (revealjs), separate from the book
├── theme/
│   └── brand.scss   # visual identity placeholder (colours, fonts; logo in _quarto.yml)
└── ch01.qmd         # Chapter 1 summary
```

## Conventions

- Topics follow the chapter specification sections (`## A.`, `## B.`, …) and the lecture slides.
- 1–2 summary slides per topic, then one self-check slide.
- A self-check is a placeholder that names a question ID from the bank:

  ```markdown
  ::: {.selfcheck qid="01.07.Medium"}
  Self-check **01.07.Medium**: short title (inserted by the build).
  :::
  ```

  Question text is never copied here: the build will pull it from the bank by its ID.
- Slide sources (`Sn`) go in speaker notes (`::: notes`).
- Summaries can be edited freely.

## Render (preview)

From the repo root:

```bash
quarto render scrom/ch01.qmd
```

Output goes to `scrom/_render/` (not committed).

## Not built yet

- The build that replaces each placeholder with the interactive question.
- SCORM packaging (manifest, completion signal, zip).
