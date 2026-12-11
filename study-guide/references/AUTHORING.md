# Authoring study guides with `studyguide.cls`

Write **content only**. Never define colours, boxes, fonts or page styles; the class owns all of them. Follow `STYLE.md`.

> **There are no formula sheets.** The class has three layouts and a course needs only `main.tex` and its content files.

**The body teaches; exam material is separate.** Write `examnote` and `pitfall` inside the topic they belong to, but the class collects them and prints them in an **Exam preparation** part after all the content, with the frequency chart and references back to each topic. Never put exam strategy in prose, keyresults or examples.

## Files for one course
```
<course>/
  main.tex      % 6-10 lines: class options, \guidesetup, \makecover, \guidecontent{content}
  macros.tex    % course notation (\newcommand, \DeclareMathOperator); preamble only
  content.tex   % parts and topics; the only large file
```
Copy a main, `macros.tex` and `content.tex` from `assets/template/`. Build with `scripts/build.sh <course>/main.tex`; the PDF is written next to `main.tex`. The script reports errors, overfull boxes and unresolved references. With no arguments it builds the three bundled examples.

Page 1 is the cover (course, title, subtitle, term, scope, note) and page 2 is the contents, in every layout. Page numbers count the cover.

## Choosing a layout
Each layout has its own visual identity. Do not mix their elements.
| layout | identity | font | palette | use when |
|---|---|---|---|---|
| `concept` | soft and rounded: rounded boxes with title bars, circle-badge part banners, pill tags, a centred cover card | Latin Modern Sans, sans maths | Fluorescent | few deep ideas; derivations matter (math, theory) |
| `applied` | classic textbook: square, rule-driven, centred part openers between heavy rules, left-bar boxes, framed title page | Century Schoolbook, CM maths | Friendly | problem-solving with figures and worked problems (physics, mechanics) |
| `survey` | flat and dense: two columns, solid dark banners, square tags, tinted blocks with a top rule, poster cover | Fira Sans, Fira maths | Refresh-Bright | many facts to memorise, broad coverage |

Corners follow the layout: concept is rounded everywhere; applied and survey are square everywhere. In figures write `rounded corners=\sgr{4}` (never a fixed `4pt`) so the radius is 0 in square layouts.

## Colour palettes
Each layout has its own palette, defined only in `studyguide/sg-palette.tex`. The roles are the same in every layout; the colours differ.

| role | used for | concept: **Fluorescent** | survey: **Refresh-Bright** | applied: **Friendly** |
|---|---|---|---|---|
| `accent` | structure: banners, headings, rules, methods | Mild Blue Green `9ECFC8` | Mild Lavender `686BB2` | Mild Dark Gray `8D8A86` |
| `key` | key results; figure series 1 | Mild Blue `8FD3EC` | Mild Summer Green `62C5B4` | Mild Cyan `78D0E2` |
| `pitfall` | pitfalls ("Watch out"); figure series 2 | Mild Pink `FFB3D9` | Mild Marigold `F26B50` | Mild Coral Pink `FFB2B9` |
| `exam` | exam preparation, frequency dots; figure series 4 | Mild Orange `FFDDB3` | Mild Fuchsia `F2BAE0` | Mild Apricot `FBB573` |
| `mark` | spare; never text or answers | Mild Yellow `F8F0A0` | Mild Citrus Green `EDE56A` | Mild Lemon Yellow `FAF486` |

- Every role has `sg-<role>-soft` (the fill) and `sg-<role>` (a mid tone for lines and frames). A light swatch is the `-soft` fill and the mid tone is a darker shade of it. A dark swatch (survey lavender and marigold, applied gray) is the mid tone and `-soft` is a tint of it.
- Boxes use the roles the same way in every layout: `key` for key results, `accent` for methods, the neutral panel grey for examples and derivations, `pitfall` for "Watch out", `exam` for "On past exams".
- Write colours in content and figures only by role (`sg-key`, `sg-pitfall-soft`, `sg-fig1`, and so on), never as hex or by colour name. Then a figure recolours itself in each layout.
- Text is always the ink colour. White text appears only on the dark survey banners and cover.

Override the font with `font=lmsans|newcent|fira`. Maths follows the text font: concept sets maths in Latin Modern Sans (`sansmath`), survey sets it in Fira Sans (`mathastext`, lining figures), and applied keeps Computer Modern beside Century Schoolbook. Survey uses Fira's lining figures, because its default oldstyle zero reads as the letter o in data. Greek letters in concept maths stay italic Computer Modern (sansmath leaves them alone). If a new maths symbol renders in the wrong face, check it in all three layouts.

## Units
Write every quantity with siunitx: `\qty{112.7}{MPa}`, `\qty{2.77}{kN.m}`, `\unit{m^4}`, `\ang{3.02}`, `\qty{150}{\celsius}`. Inside maths, units come out upright in the maths font. Never write `\,\text{mm}` or `$5$\,mm` in an equation.

## Setup
```latex
\guidesetup{course=COURSE 101, title=Final exam study guide, subtitle=Course name,
  term=2026W1, papers=10,    % optional: scope=cumulative
  papernote={Number of the last 10 papers with a question on each topic.}}
```

## Structure
```latex
\guidepart{Title}{scope line: topics, lectures, which midterm}
\topic[weight=3, freq=6, lec={09--10}, label=sec:x]{Title}
\subsection{...}            % optional, inside long topics
```
- `weight`: 1 = minor, 2 = normal (default), 3 = core. Leave it at the default unless the topic is clearly more or less important than its neighbours.
- `freq`: number of past papers with a question on the topic. Topics with `freq` appear in the chart at the start of Exam preparation, sorted by count.
- `lec`: lecture numbers. In survey layout they show before the title; otherwise they show below it.

## Environments (in this order within a topic)
| env | holds | concept | applied | survey |
|---|---|---|---|---|
| prose | at most 3 sentences | text | text | text |
| `definition[term]` | one definition | numbered run-in | bold run-in | bold run-in |
| `keyresult[title]` | formulas and facts to memorise | framed box (Key results bar) | *Key results* subsection | plain |
| `derivation[title]` | why a result holds | grey box | *Why it works* | dropped |
| `method[title]` | numbered steps | green tinted box | *Method* subsection | bold run-in |
| `example[source]` | worked problem; end with `\answer{}` | numbered framed box | *Worked example* subsection | small run-in |
| `examnote[subhead]` | what past papers ask | moved to Exam preparation | same | same |
| `pitfall[subhead]` | mistake plus fix | moved to Exam preparation | same | same |
| `compare{colspec}` | booktabs table: header, `\midrule`, rows | | | |
| `notation` | rows `object & ours & also written` | | | |
| `selftest[title]` | `\qa{question}{answer}` items, end of a part | | | |

## Figures (never floats)
```latex
\fullfig{<tikzpicture>}{caption}
\sidefig{<text or keyresult>}{<tikzpicture>}{caption}   % stacks in survey layout
```
Use styles from `sg-figures.tex` only: `crv crv2 crv3 crv4`, `ax guide lead dot vec region region2 tile`, `sm lbl note tag` (`tag` adds a white halo for a label that must cross a line); pgfplots `clean` (sketch), `plot` (numeric), `midaxis` (axes through the origin), `stem` (stem plots), `toplegend` (legend above the plot, never inside it); mechanics: `member memberA body load moment dimline pinnode`, pics `pinsup rollsup`, `\wallL \wallR \ceiling \groundline`; matrices: `\sgmat{x,y}{label}{n}{{row},{row}}{\cellplain|\celllower|\cellupper}`.
Colours in figures: lines and fills use the mid tones `sg-accent sg-key sg-pitfall sg-exam sg-mark` and their `-soft` swatches; text labels use the deep `-text` tones (`sg-accent-text` etc.) or `sg-ink`/`sg-muted`. Never colour small text with a mid tone.

## Inline helpers
`\answer{x}` boxed result (use `\qty` inside), `\annot{...}` muted label beside a displayed formula (`J &= \frac{\pi}{2}r^4 && \annot{solid}`), `\sep` separator in scope lines, `\mem` (not on the official formula sheet), `\nottested`, `\aside{...}` small muted note, `\term{...}` bold term.

## Figure checklist
Look at every figure at 150 dpi before finishing.
- No label touches a curve, an axis, a tick label or another label. Move the label or use `tag`.
- Every marked point lies where its coordinates say. Compute the position from the data, not by eye.
- Axis labels sit beyond the arrow tip. Legends go above the plot (`toplegend`).
- Tick labels do not collide with plotted lines; start the curve at the axis or shorten it.
- A figure fits its column. In survey layout a `\sidefig` or `\fullfig` is at most about 7 cm wide.

## Layout rules
- Put course macros in `macros.tex`, not `content.tex`.
- Put no `figure`/`table` floats in content; use `\fullfig` and `compare`.
- Keep displays in `keyresult` narrow: one relation per line in `align*`. Survey columns are about 8 cm wide; a long line shows as an overfull box in the build report.
- Use `\annot` only inside `align*`. Keep it short (about four words in survey, six elsewhere); a long label overflows the box.
- In `compare`, use `L` (wrapping) for text columns and `l` only for short labels or numbers. A long cell in an `l` column does not wrap and runs off the page.
- Long course, title or topic names are shrunk in the running header to fit. Keep topic titles under about 50 characters so the header stays readable.
- Treat every `overfull>1pt` in the build report as a defect and shorten the line or label.
- Do not name colours in captions or prose ("in red"); the palette can change.

## Regression test for the class
`assets/example/` holds one document that exercises every environment and edge case (long titles, five parts, `freq` above `papers`, missing `freq`, wide tables, side figure with a key result, pgfplots legend, subsections, long examples, self-test), in all three layouts. It also shows what each environment looks like in use. Its numbers are placeholders. Build it after any change to the class:
```
scripts/build.sh
```
It must report zero errors and zero overfull boxes.
