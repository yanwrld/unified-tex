---
name: study-guide
description: Build an exam study guide (LaTeX, compiled to PDF) from a folder of course notes, slides, past exams and problem sets. Use when the student wants a study guide, revision guide, exam prep or cheat-sheet-style summary of a course. Produces one main guide in one of three layouts (concept, applied, survey) with key results, methods, worked examples from real past papers, figures, and an exam-preparation section ranked by how often each topic is tested. Does not make formula sheets.
---

# Study guide builder

Turns a folder of course material into a single, dense, exam-focused PDF study guide. One LaTeX class (`assets/studyguide/studyguide.cls`) provides three layouts; you write content only.

## Before you start
1. Read `references/WORKFLOW.md` (the process), `references/AUTHORING.md` (structure, environments, figure checklist) and `references/STYLE.md` (prose rules). Do this before writing any content.
2. Check that `pdflatex` runs. The class needs these packages: tikz, pgfplots, tcolorbox, siunitx, kvoptions, mathtools, booktabs, tabularx, enumitem, titlesec, fancyhdr, lastpage, microtype, needspace, adjustbox, etoolbox, hyperref, FiraSans, mathastext, sansmath, newcent, lmodern. If the environment cannot compile, say so and deliver the `.tex` source without claiming it was checked.

## Steps
1. Inventory the source folder; past exams first. Note any file you cannot read.
2. Pick a layout: `concept` (few deep ideas, derivations), `applied` (worked-problem courses with figures), `survey` (many facts, broad coverage).
3. Copy `assets/template/` into the course folder (`main-<layout>.tex` becomes `main.tex`; keep `macros.tex` and `content.tex`). Fill in `\guidesetup`, then write one content file per part.
4. Build with `scripts/build.sh <course>/main.tex` and fix every error and every `overfull>1pt`.
5. Render the pages to images and look at them, figures at about 150 dpi. Fix overlapping labels, labels on lines or axes, and plotted points that are not at their computed position.
6. Deliver the PDF and the source folder. State what you read, what you could not read, and any check you skipped.

## Rules
- Make only the main guide. There are no formula sheets.
- Never define colours, boxes, fonts or page styles in a guide. Use role names (`sg-key`, `sg-pitfall`, `sg-fig1`, ...), never hex values or colour names.
- Never mix rounded and square elements inside one layout. Write `rounded corners=\sgr{4}` in figures, not a fixed radius.
- Worked examples use real numbers from the sources and cite them. Recompute every answer. Do not invent data.
- Plain prose, declarative sentences, no filler (see `STYLE.md`). Visuals carry the appeal.

## Files
- `assets/studyguide/`: the class, palette, fonts and figure styles. Do not edit when making a guide.
- `assets/template/`: blank starting point for a course, one main per layout.
- `assets/example/`: one document per layout that uses every environment. Read it to see the intended quality and markup. Its numbers are placeholders.
- `scripts/build.sh`: build and report. With no arguments it builds the three examples.
