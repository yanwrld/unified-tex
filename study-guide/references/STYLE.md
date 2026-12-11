# Writing style for study guides

The reader is a student revising for an exam. Every sentence must help them answer an exam question.

## Rules
1. Use declarative sentences. Put one fact in each. Give the fact first, then the condition it holds under: "LU fails when a zero pivot has a nonzero entry below it."
2. Exam weight decides length. A topic on 6 of 10 papers gets a method, an example and pitfalls. A topic on 1 paper gets a keyresult and nothing more. How interesting a topic is does not matter.
3. Use the course's notation. If the textbook, slides and exams differ, add one row to the `notation` table rather than explaining in prose.
4. Prefer a figure, then a table, then a list, then prose. If a figure says it, drop the paragraph.
5. Open each topic with at most 3 sentences of prose. Put everything else in the semantic environments.
6. Worked examples use real exam or lecture numbers and cite the source in the optional argument: `\begin{example}[2025 final, Q7]`.
7. Formulas and calculations are never squeezed inline into bullets or sentences. Every formula a student must use, and every step of a worked calculation, gets its own displayed line (`align*`), with the substitution shown before the result. Put labels beside the formula with `&& \annot{solid}`, not in a bullet. Bullets hold words: conditions, definitions, consequences.
8. Pitfalls state the mistake and the fix: "Use the internal torque in each segment, not the applied torque."

## Banned
- Framing labels and phrases: "Big idea", "Intuition", "the key insight", "the trick is", "think of it as", "the punchline", "under the hood".
- Signposting: "notice that", "note that", "it's worth noting", "importantly", "crucially", "remember that", "in other words", "simply", "just" (as a softener), "of course", "clearly".
- Rhetorical questions, exclamation marks, second-person pep ("you've got this"), em-dash asides.
- Analogies the course itself does not use.
- Restating a formula in words right after the formula.
- Sentences that describe the guide ("this section covers…") outside the cover page.

## Labels and captions
- `\annot` labels are noun phrases of about four words: "true stress, to UTS".
- Figure captions state what the figure shows and, if needed, the source and the values used. They do not explain the theory again.

## Quick self-check before compiling
- Can any sentence be deleted without losing an examinable fact? If so, delete it.
- Is every number in an example traceable to a source?
- Does each `keyresult` hold only things a student must reproduce?
