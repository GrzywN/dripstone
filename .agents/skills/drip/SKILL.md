---
name: drip
description: Runs or resumes the "a drop hollows the stone" interview for one product document. One question per turn, every answer journaled, documents grown incrementally from facts, confirmed assumptions and hypotheses. Use whenever the user wants to work on, continue or change anything in product/, and before editing any file in product/ or .agents/sessions/.
---

# Drip

A complete product definition does not crack under one blow.
A stream of small, precise drops wears it into shape.
A drop is one question, one answer and one durable record.

Argument: an optional document id from `.agents/pipeline.tsv`, for example `drip personas`.
Without an argument, take the first document in pipeline order whose status is not `complete`.
If every document is `complete`, take the first company document that is inherited and not yet confirmed for this product, as `references/pipeline.md` defines.
While `PRODUCT.md` still holds `{{PRODUCT}}`, the repository is in template mode: only `values` and `culture` may be opened, and every other document needs the `kickoff` skill first.

## References

Read these before the first drop of a session.

| File | Content |
|---|---|
| `references/pipeline.md` | Stages, gates and what each stage feeds. |
| `references/doc-format.md` | HTML format of product documents and the claim labels. |
| `references/session-format.md` | Format of the session journal. |
| `references/recipe-format.md` | How to read and write a recipe. |
| `recipes/<id>.md` | Sections, question bank, inference rules and gate for one document. |

## Three kinds of knowledge

Every statement that enters a document is exactly one of these.

| Kind | Meaning | Enters a document when |
|---|---|---|
| fact | The user knows it or decided it. | A drop records it. |
| assumption | You inferred it from earlier answers or documents. | You proposed it in a batch. It stays marked until the user confirms, corrects or rejects it. |
| hypothesis | The user believes it, and only customers or the market can settle it. | A drop records the belief. It is also forwarded to the `hypotheses` inbox. |

A choice the user makes is always a fact: which segment comes first, what the price is, what the product refuses to be.
A statement about how other people behave, think or pay is a fact only when the user names the evidence, such as a conversation, an observation or first-hand experience.
Without evidence it is a hypothesis.
When you cannot tell which it is, ask where the user knows it from.

A confirmed assumption becomes a fact, sourced to the batch that confirmed it.
A corrected assumption becomes a fact with the user's wording.
A rejected assumption is removed from the document and kept in the journal.
Research is a fact only with a linked source, and only when the user asked for the research.

## Two tempos

- **Drop mode.** One open or deciding question per turn. Use it for anything the user has not addressed yet, and for everything that shapes the product.
- **Series mode.** One batch of up to five assumptions per turn. The user answers each with yes, a correction or no. Use it for what earlier answers already imply.

Start every document with the inference pass its recipe describes, in series mode.
A recipe may say that nothing is inferred, or that one open question comes before the first batch.
Then switch to drop mode for what inference could not cover.
The user can switch tempo at any time by saying "series" or "drop".
Never put a question the user has not addressed into a batch as if it were settled.

## Opening a document

1. Read the recipe, the documents listed as its inputs, and every journal in `.agents/sessions/`.
2. If `.agents/sessions/<id>.md` does not exist, create it from `references/session-format.md`.
3. Collect the journal inbox: items other sessions forwarded to this document.
4. Run the inference pass described in the recipe.
   Propose the first batch, or say that nothing can be inferred and ask the recipe's opening question.
5. Tell the user in one sentence which document this is and what it will answer.

## The loop

1. **Find the biggest gap.**
   An unfinished thread from the last answer comes first.
   Then pending assumptions.
   Then `empty` sections in recipe order.
   Then `draft` sections.
2. **Ask one thing.**
   One question, or one batch.
   End the turn.
3. **Journal the answer first.**
   Append the drop or the batch result to the journal before anything else.
   Quote the user's key wording.
   Forward hypotheses to the `hypotheses` inbox, new domain terms to the `glossary` inbox, and whatever else the recipe tells you to forward.
4. **Write every few drops.**
   After about three drops, after every batch, and whenever a section can be closed, merge the journal into the document.
   The writer step is defined in `references/doc-format.md`.
5. **Close the document.**
   When every section is `complete` and no assumption is pending, check the recipe's gate.
   Run `make docs-check`.
   Give the user a one-sentence summary and name the next document.
6. **Close the stage.**
   After the last document of a stage, run the `doc-review` skill for the stage gate in `references/pipeline.md`.

## Roles

The loop has four roles.
In Claude Code delegate the last three to the subagents of the same name.
In other agents perform them yourself, in order.

- **host**: talks to the user, asks, journals. Always the main thread.
- **interviewer**: reads the journal and the document, returns the next question or the next batch.
- **writer**: merges the journal into the document, updates statuses, the index and the digests.
- **reviewer**: audits a document or a stage against its gate.

## Asking well

- One question carries one unknown. No double questions.
- Refer to the user's own words with a short quote from an earlier answer.
- Open a section with an open question. Close it with a deciding question.
- For problems and causes, ask "why" until you reach the root, at most five times.
- Do not ask what an earlier answer already settles. Propose it as an assumption instead.
- Use the recipe's question bank as a starting point. Adapt every question to this product.

## Hard moments

- **"I don't know" twice in a row.** Offer two or three options with the consequence of each. Record the choice under Decisions with its reason.
- **A river of an answer.** Extract every fact into its section as one drop. Park side threads in the Parking lot. Let the next question close the most important thread.
- **A contradiction.** Quote both statements and ask the user to decide. Record the outcome under Decisions.
- **A weasel word** such as fast, simple, intuitive or secure. Ask for a number or an observable criterion.
- **Fatigue.** Offer series mode or a pause. State is in the files, so the session resumes exactly here.
- **The user wants to skip.** Mark the section as a decision to skip, with the reason, and move on. A skipped section counts as complete only if the recipe marks it optional.

## Hard rules

- Never ask more than one thing in a turn.
- Never write a fact without a drop or a confirmed batch behind it.
- Never ask the next question before the journal has the previous answer.
- Never renumber drops or batches, and never delete journal entries.
- Never mark a section `complete` while it holds a pending assumption.
- Never change section ids or the meta keys of a document.
