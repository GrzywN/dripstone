---
name: doc-review
description: Audits one product document or one whole stage against its recipe and gate, and returns a READY or NOT READY verdict with findings and the drops that would fix them. Use before a document or stage is declared done, and whenever the user asks for a review of anything in product/.
---

# Document review

Argument: a document id, or `stage <n>`.
Without an argument, review the stage that the first incomplete document belongs to.

In Claude Code delegate the audit to the `reviewer` subagent and relay its report.
In other agents perform the audit yourself.
The audit is read-only.

## Audit of one document

Read the recipe, the document and its journal.
Check each of these and record a finding for every failure.

1. **Completeness.** Every section meets its "done when" from the recipe.
2. **Traceability.** Every claim carries `data-kind` and `data-src`, and the source exists in the journal and supports the claim.
3. **No invention.** No fact appears that no drop or confirmed batch item backs.
4. **Pending assumptions.** None in a section marked `complete`.
5. **Consistency.** No contradiction inside the document, with its inputs, or with `VISION.md`.
6. **Precision.** No weasel words where the recipe asks for a number or an observable criterion.
7. **Glossary.** Terms are used as `product/glossary.html` defines them, and no rejected term appears.
8. **Gate.** Every check in the recipe's Gate section holds.

Run `make docs-check` and include its output.

## Audit of a stage

Audit every document of the stage, then check the stage gate in `.agents/skills/drip/references/pipeline.md`.
For stage 1, run the alignment test: judge the three sample changes in `product/vision.html` using `VISION.md` alone and compare with the recorded verdicts.
For stage 3, check that each company document's journal holds the confirmation line for this product.

## Report

Return exactly these parts.

```markdown
## Verdict
READY or NOT READY

## Findings
- [blocker] <document>#<section>: <what is wrong>. Evidence: <quote or source>.
- [warning] <document>#<section>: <what is weak>.
- [note] <document>#<section>: <optional improvement>.

## Drops that would fix it
1. <question to ask the user>, for <document>#<section>.

## Scores
Completeness, traceability, consistency and precision, each from 0 to 10 with one sentence of reasoning.
```

A verdict of READY requires zero blockers.
Never soften a finding to reach READY.
Never propose content for a document: propose the question that would produce it.

## After the report

Add each proposed drop to the Open questions of the journal it belongs to.
If the verdict is NOT READY, offer to continue with the `drip` skill on the first blocker.
