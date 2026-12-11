# unified-tex

A Claude skill (`study-guide/`) for making LaTeX exam study guides from a folder of course material. One class (`study-guide/assets/studyguide/studyguide.cls`) with layouts `concept` (soft, rounded), `applied` (classic textbook, square) and `survey` (flat, dense, Fira Sans). Keep each layout's identity distinct and consistent: never mix rounded and square elements within one layout.

- **There are no formula sheets.** Build only the main guide.
- **Never commit course material or built output.** Guides made from real course files go under `local/` (git-ignored), along with any private samples. `*.pdf` and LaTeX build files are ignored everywhere. Committed examples and templates use placeholder content only.
- The skill must stay self-contained: `SKILL.md` and everything it references live inside `study-guide/`, with relative paths. Keep `SKILL.md` short and put detail in `study-guide/references/`.
- Process: `study-guide/references/WORKFLOW.md`. Structure, environments, figure checklist: `AUTHORING.md`. Prose rules: `STYLE.md`. Read them before writing content.
- Build with `study-guide/scripts/build.sh <course>/main.tex`. Treat any error or `overfull>1pt` in its report as a defect.
- After changing anything in `study-guide/assets/studyguide/`, run `study-guide/scripts/build.sh` with no arguments (builds `assets/example/` in all three layouts), then look at the PDFs.
- Look at every figure at 150 dpi: no overlapping labels, no labels on lines or axes, every plotted point at its computed position.
- Palettes are per layout (concept Fluorescent, survey Refresh-Bright, applied Friendly); see `AUTHORING.md` and `assets/studyguide/sg-palette.tex`. Use role names (`sg-key`, `sg-pitfall`, ...) in content, never raw colours.
