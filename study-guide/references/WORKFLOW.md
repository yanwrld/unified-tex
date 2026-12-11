# Workflow: from a source folder to a study guide

## 1. Inventory the sources
- List every file in the folder the student points to: slides, lecture notes, textbook chapters, problem sets, past exams and midterms, the official formula sheet, the syllabus.
- Read the syllabus and exam coverage first. They decide the parts and what is out of scope.
- Read past exams next. They decide which topics get weight and which examples to use.
- Then read slides and notes, topic by topic.
- If a file cannot be read, say so. Do not write about a topic from a source you did not read.

## 2. Plan before writing
- Pick the layout from the table in `AUTHORING.md`: `concept`, `applied` or `survey`. Ask the student only if the course does not make it clear.
- Group topics into 3 to 6 parts that follow the course order. One content file per part.
- For each topic record: `weight`, `freq` (count past papers with a question on it, from the exams themselves), and lecture numbers.
- Note the notation clashes between slides, textbook and exams. They go in one `notation` table.
- Mark formulas that are not on the official formula sheet with `\mem`.

## 3. Write
- Copy `assets/template/` to the course folder and fill it in. Write content only; the class owns colours, boxes, fonts and page styles.
- Follow `STYLE.md` for prose and `AUTHORING.md` for structure and environments.
- Worked examples come from real exam or lecture problems. Use their numbers and cite the source in the optional argument. Recompute every answer. Never invent a number.
- Draw figures for anything geometric or graphical. Compute plotted points from the data.

## 4. Build and check
- Build: `scripts/build.sh <course>/main.tex`. The report must read `errors=0 overfull>1pt=0 overfull-vbox=0 unresolved=0`. Any other result is a defect to fix, not to note.
- Render the PDF to images (for example `pdftoppm -r 150 -png main.pdf page`) and look at every page. A clean log does not catch overlapping labels or misplaced dots.
- Figures at about 150 dpi: no overlapping labels, no labels on lines or axes, every plotted point at its computed position.
- Reread each worked example against its source.
- Report results as they are: a failed build, a skipped check or an unviewed page is stated, not smoothed over.

## Limits to remember
- `l` columns in a `compare` table do not wrap. Use `L`.
- Keep topic titles under about 50 characters, or the running header shrinks.
- Keep `\annot` labels to about four words.
- In the concept layout, Greek letters in maths stay italic Computer Modern. In the survey layout, `\varepsilon` is mapped to Fira's `\epsilon`. Check any other Greek variant before using it there.
- Rebuild a survey guide after any font change. Fira widens text, so labels that fit before can collide.

## Changing the class
After changing anything in `assets/studyguide/`, run `scripts/build.sh` with no arguments (the three bundled examples) and look at every page of each PDF.

## Housekeeping
- Keep scratch files, test renders and contact sheets outside the skill folder.
- Never commit course material or built PDFs. Guides made from a student's own materials stay on their machine.
