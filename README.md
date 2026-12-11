# unified-tex

A Claude skill that turns a folder of course material (notes, slides, past exams) into an exam study guide, typeset in LaTeX.

The skill lives in [`study-guide/`](study-guide/). It bundles one LaTeX class with three layouts, a blank template, a worked example per layout, writing rules and a build script.

| layout | look | suited to |
|---|---|---|
| `concept` | soft, rounded, sans | few deep ideas, derivations |
| `applied` | classic textbook, square, serif | worked problems and figures |
| `survey` | flat, dense, two columns | many facts to memorise |

## Use it
- **Claude app:** zip the `study-guide/` folder and upload it under Settings, Capabilities, Skills. Then give Claude your course folder and ask for a study guide.
- **Claude Code:** copy or link `study-guide/` into `~/.claude/skills/` (or a project's `.claude/skills/`).

Compiling needs `pdflatex` (TeX Live or MiKTeX) with the packages listed in [`study-guide/SKILL.md`](study-guide/SKILL.md).

## Build by hand
```
study-guide/scripts/build.sh                 # the three bundled examples
study-guide/scripts/build.sh path/to/main.tex
```

## Copyright
This repository contains no course material and no generated guides. Guides made from your own course files stay on your machine: build them under `local/` (ignored by git), and do not publish them. The bundled examples use placeholder content.

## Licence
MIT, see [LICENSE](LICENSE).
