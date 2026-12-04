---
name: "banker"
description: "Use when turning course material (slides, textbook chapters, practice questions) into a randomised, auto-gradable question bank for Moodle or similar quiz systems."
---

# Banker: building randomised, deterministic test banks

Banker turns course material into a bank of questions in which every student gets a different version, every version tests the same thing at the same difficulty, and every version has exactly one defensible answer.

## Core requirement (drives every decision)

1. **Deterministic.** Answers must be machine-gradable. Allowed types only:
   - **SC**: single choice (true/false = SC with 2 options)
   - **MC**: multiple choice (default: 5 options shown, 2-3 correct, never 0, never all)
   - **NUM**: numeric, with explicit tolerance and rounding instruction
2. **Equivalent versions.** Randomise the surface (wording, numbers, scenario), never the construct being tested.
3. **Anchored to the source.** "Correct" means correct according to the course material. Every item cites its source (slide number, book practice question, data exercise).

Never assume on open decisions (version counts, scope beyond the source, ambiguous items): list them for the user at the end.

## Inputs

- Chapter material: slides and/or book chapter text.
- Existing questions (e.g. Moodle XML exports, book practice questions, data exercises).
- Chapter number, used in IDs.

## Process

### Step 1: Extract testable claims
Read the source and list atomic claims: single statements that are true or false (definitions, rules, relationships, warnings). Each claim is a candidate question.
Drop: open discussion prompts, hands-on projects, opinion, and trivia (specific numbers nobody needs to memorise). Trivia may appear as scenario context, never as the thing asked.

### Step 2: Decide what the student must do (sets type and difficulty)

| Student must... | Type | Difficulty |
|---|---|---|
| Recognise a definition | SC | Easy |
| Apply a concept to a new case | SC (scenario) | Medium |
| Compute something the concept implies, one step | NUM | Medium |
| Compute with a trap (e.g. inclusive counting) | NUM | Hard |
| Tell apart neighbouring concepts / judge several statements | MC | Hard |
| Accept a counter-intuitive principle | SC | Hard |

Difficulty definitions:
- **Easy**: recall, wording close to the source.
- **Medium**: transfer to an unseen case, or a one-step calculation.
- **Hard**: a trap, several steps, close-concept discrimination, or a correct answer that goes against intuition.

### Step 3: Convert open-ended source questions

| Source asks | Convert to |
|---|---|
| "Define X" | SC: which statement defines X |
| "Give an example of X" | Invert: give the example, the student classifies it |
| "List advantages / disadvantages" | MC "select all advantages", with the other list as distractors (flip variant) |
| "Discuss / argue" | MC: each point of a model answer is a correct statement; common mistakes are distractors |
| "Would each rule work?" | Binary SC, one rule per version |
| Data exercise / project | Extract the principle it demonstrates, test that |

**Exclusion rule:** if reasonable experts could disagree about the answer, drop the item and tell the user why.

One claim can support a ladder of questions (forward calculation, inverse calculation, classification, trap version). Use ladders for central concepts: they stop students from memorising a formula without understanding it.

### Step 4: Choose the randomisation pattern
Ask: what can change without changing what is tested?
- **A, statement pool**: the concept is a fixed fact. Vary wording and which distractors are drawn; write 2+ correct phrasings where possible.
- **B, scenario pool**: the concept is a classification rule. Fixed options (the categories), varying cases.
- **C, generated data**: the concept implies a calculation. Numbers or small tables drawn from stated ranges; answer computed from them.
- **Hybrid**: a conceptual SC with generated numbers, so the reasoning is identical but "the answer is B" cannot be shared.
- **Flip variant**: one pool, two question variants ("which are advantages" / "which are disadvantages"); the other kind becomes the distractors.

### Step 5: Write the correct answers
- Paraphrase the source claim; Easy stays closer to the source wording, Medium/Hard moves further away.
- Write several correct phrasings where possible.
- A correct answer must be true in every version.

### Step 6: Write the distractors
Sources:
1. **Swaps**: reverse the relationship (rows/columns).
2. **Neighbouring concepts** from the same chapter (tests discrimination).
3. **Misconceptions the source warns against** (best Hard distractors).
4. **The other list** (flip variants).
5. **Over-generalisations** ("always", "guarantees"): use sparingly and balance them, so strong wording also appears in some correct statements.

Every distractor must:
- be wrong according to the source, not merely "less good";
- match the correct option in length and grammar;
- never be arguably correct (if it is, drop it);
- avoid "all/none of the above" (breaks when options are shuffled);
- never be simultaneously true with another option in an SC item.

### Step 7: Size pools and set parameter ranges
- Count distinct versions before choosing how many to generate:
  - statement pool: k correct x C(m, draws) combinations;
  - scenario pool: number of scenarios;
  - generated data: effectively unlimited.
- Pool must be at least as large as the planned version count; otherwise add items or lower the count, and say so.
- **Answer invariance:** no parameter value may flip or break the answer logic. Add explicit constraints (e.g. a random sample must stay large; an "unbalanced" panel must have at least two differing spans; draw balanced/unbalanced explicitly so both occur).
- Realistic values; arithmetic doable without a calculator unless intended; integer answers where needed; tolerance 0 for counts, stated tolerance and rounding for anything else.

### Step 8: Write the feedback
- Explain the principle and restate the source definition, not just the letter.
- For Hard items, say why the tempting answer fails.
- Valid for every version: no reference to a specific option position or number unless generated with the question.

### Step 9: Check the chapter as a whole
- **Coverage:** every source section has at least one item; every source practice question is mapped or explicitly excluded with a reason.
- **Gap filling:** after mapping the source questions, add items for uncovered topics.
- **Balance:** difficulty mix around 30/50/20 (Easy/Medium/Hard); types mixed; topic weight roughly proportional to source emphasis.
- **Quantity:** at least 20 questions per chapter; more is better.

## Per-question checklist (run on every item)

1. Tests one claim, traceable to a slide or book page?
2. Type and difficulty follow from what the student must do?
3. All versions test the same thing at the same difficulty?
4. Exactly one answer (or answer set) defensible in every version?
5. Every distractor wrong according to the source, yet plausible?
6. No clue from length, grammar or absolute words?
7. No parameter value can flip the answer?
8. Feedback explains the principle and works for every version?
9. Pool large enough for the planned version count?

If an item fails a check, fix it or drop it; never ship it silently.

## Output format (Quarto markdown, one chapter per file)

**ID scheme:** `CC.QQ.Difficulty` (chapter, question number, Easy/Medium/Hard). One question = one quiz category filled with randomised versions.

**Chapter structure:**
1. `# <Chapter title>` (the book project numbers chapters itself).
2. `## Summary`: a table with columns ID | Diff. | Type | Pat. | Topic | Source, plus a caption giving difficulty and type counts.
3. Topic sections (`## A. ...`, `## B. ...`), each holding question entries.

**Entry template:**

```markdown
### CC.QQ.Difficulty: Short title {-}

**Type:** SC | MC (5 shown, 2-3 correct) | NUM (tolerance x) · **Pattern:** A | B | C · **Source:** S#, PQ#, DE#

**Question variants** (pattern A) / **Template** (patterns B, C)

**Correct statements** / **Distractors** (A)
**Options (fixed)** + **Scenario pool (correct answer in brackets)** (B)
**Parameters** + **Answer** formula + **Worked example** (C)

**Feedback.** Principle, source definition, why the tempting answer fails.
```

Use unnumbered headings (`{-}`) for question entries. Avoid Unicode symbols that may break PDF engines; prefer LaTeX math (`$\times$`) or words.

## Final report to the user

After producing a chapter, give a short list of:
- items excluded and why (ambiguous, hands-on, opinion);
- content that goes beyond the source and needs checking;
- pools smaller than the planned version count;
- any checklist item that could not be fully satisfied.

