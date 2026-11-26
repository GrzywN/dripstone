# Dripstone

This repository was created from the dripstone template.
It turns a product idea into a complete, evidence-backed product definition, one answer at a time.
The method is "a drop hollows the stone": one precise question per turn, and every answer is saved before the next question.

Read `PRODUCT.md` and `VISION.md` before any product work.
They are short digests of the full documents in `product/`.

## Iron rules

1. Ask one thing per turn.
   That is one question in drop mode, or one batch of up to five assumptions in series mode.
   Then end the turn and wait.
2. Never invent facts.
   A statement enters a document as a fact only if the user said it, and it carries the drop that proves it.
   What you infer from earlier answers is an assumption and stays marked until the user confirms it.
   What only customers or the market can answer is a hypothesis and belongs in `product/hypotheses.html`.
3. Save before you ask.
   Append the drop to the session journal before you ask the next question.
4. Grow documents incrementally.
   Update a document every few drops.
   Never rewrite a document from scratch.
5. A document with a pending assumption is not complete.

## Map

| Path | Content |
|---|---|
| `product/` | Product documentation as plain HTML with no build step. Open `product/index.html` in a browser. |
| `PRODUCT.md`, `VISION.md` | Digests of `product/` that agents load on every session. |
| `GOAL.md` | Contract for the long implementation run. Written in stage 8. |
| `.agents/pipeline.tsv` | Ordered list of documents. The single source for document order, paths and stages. |
| `.agents/skills/` | Skills in the Agent Skills format. Canonical location. |
| `.agents/sessions/` | Interview journals, one per document. The source of truth for what the user said. |
| `.agents/state/` | State of long runs. |
| `.claude/` | Claude Code adapter: skill symlinks, subagents, settings. |
| `scripts/` | Shell scripts behind the Makefile targets. |

## Skills

| Skill | Use |
|---|---|
| `kickoff` | First run in a new repository. Collects setup choices and starts the first interview. |
| `drip` | Runs or resumes the interview for one document. Without an argument it picks the next incomplete document. |
| `product-status` | Shows progress across the pipeline and recommends the next step. |
| `doc-review` | Audits one document or one stage against its gate. |
| `vision-check` | Judges whether a proposed change fits the vision. |

The interview method, the document format and the recipe format live in `.agents/skills/drip/`.
Read `.agents/skills/drip/SKILL.md` before you touch anything in `product/` or `.agents/sessions/`.

## Commands

Use the Makefile for every project task.
It is the stack-independent contract of this repository.

| Target | Purpose |
|---|---|
| `make status` | Pipeline progress, read from the documents. |
| `make docs-check` | Consistency of documents, the index and the digests. |
| `make doctor` | Environment and repository health. |
| `make decisions` | Decision history from commit trailers. |
| `make lint`, `typecheck`, `analyze`, `test`, `build` | Stubs until the stack is chosen in stage 7. |
| `make verify` | Runs every check in order. The only gate `GOAL.md` accepts. |

Run `make docs-check` after every change in `product/`.

## Conventions

- Language: files for agents are in English.
  Product documents and the interview use the language set as `language:` in `PRODUCT.md`.
- Section ids in `product/*.html` are stable English identifiers.
  Never rename them.
  Only the visible text follows the product language.
- Every claim in a document carries `data-kind` and `data-src`.
  The format is defined in `.agents/skills/drip/references/doc-format.md`.
- Markdown: one full sentence per physical line.
- Use a plain hyphen.
  Do not use the em dash.
- Commits follow Conventional Commits and the history stays linear.
  A commit that makes a decision records it in the body as Context, Decision and Rejected, with an `ADR: <title>` trailer.
  A decision that replaces an earlier one adds a `Supersedes: <sha>` trailer.

## Do not

- Do not commit unless the user asks, or `GOAL.md` tells you to.
- Do not ask a question that a journal already answers.
  Search `.agents/sessions/` first.
- Do not edit a complete document without a new drop that justifies the change.
- Do not edit `product/index.html` or the digests by hand outside the writer step.
  They mirror the documents.
- Do not add a README or an example file inside `.agents/skills/` or `.claude/`.
  Tools register stray Markdown files there as commands.
