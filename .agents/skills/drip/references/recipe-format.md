# Recipe format

A recipe tells the drip engine how to build one document.
It lives at `.agents/skills/drip/recipes/<id>.md`, where `<id>` is the document id in `.agents/pipeline.tsv`.
The engine is the same for every document.
Everything specific to a document is in its recipe.

## Template

```markdown
# Recipe: <document title>

doc: <path>
stage: <n>
inputs: <comma-separated document ids, or none>
digest: <file that mirrors this document, or none>

## Purpose

Two or three sentences.
What decision this document makes possible, and who or what reads it later.

## Sections

| id | Title | Done when |
|---|---|---|
| `<section id>` | <heading> | <observable completion criterion> |

## Inference

What the engine may propose as assumptions before asking anything, and from which inputs.
What it must never infer and always has to ask.

## Question bank

### <section id>

- Opening: <open question>
- Deepening: <follow-up>
- Deciding: <question that closes the section>

## Rendering

How each section is laid out in HTML: list, table with named columns, definition list, quote.

## Challenge

Wording and patterns the engine pushes back on in this document.

## Gate

Checks that must hold before the document is `complete`.
```

## Rules

- Section ids are kebab-case English. They match the `id` attributes in the document exactly and in the same order.
- Every "done when" is observable: a count, a named field, a number with a unit. "Is clear" is not a criterion.
- The question bank gives two to four questions per section. They are starting points that the engine adapts, not a script.
- Inference rules name the input document and section they draw from, written as `<document id>#<section id>` in backticks.
- Short notes that define terms used in the Sections table may follow the table.
- A section the user may skip is marked `(optional)` after its title.
- A recipe never contains product content. It contains only method.
- Keep a recipe under about 120 lines. The engine reads it in full at the start of every session.
- One full sentence per line. Plain hyphens, no em dash.

## Adding a document

1. Add a row to `.agents/pipeline.tsv`.
2. Write the recipe.
3. Create the document from the skeleton in `doc-format.md`, with one section per row of the recipe's Sections table.
4. Add a row to `product/index.html` with `data-doc` and `data-status="empty"`.
5. Run `make doctor` and `make docs-check`.
