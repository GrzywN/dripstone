# Pipeline

The ordered list of documents is `.agents/pipeline.tsv`.
That file is the single source for order, ids, paths and stage numbers.
This file explains what each stage is for and when it is done.

A stage is done when every document in it is `complete` and its gate holds.
Do not start a later stage while an earlier one is open, unless the user decides to and you record that under Decisions.

## Stage 0. Kickoff

Handled by the `kickoff` skill.
It records the product name, the one-sentence brief, the language, the product type, the technical level and the decision-history mode in `PRODUCT.md`.

## Stage 1. Strategy: why and for whom

| Document | Feeds |
|---|---|
| `vision` | Every later document. The alignment test is what `vision-check` applies. |
| `personas` | Value proposition, journey, design directions. |
| `value-proposition` | Business Quilt, tone of voice, landing copy. |
| `business-quilt` | Metrics, hypotheses, risks. |
| `glossary` | Naming in documents, UI and code. It grows through its inbox. |

The glossary reopens whenever a later session forwards a term to it.
A reopened glossary does not reopen stage 1 and does not block a later stage.

Gate: three sample changes can each be judged as aligned or not aligned using `VISION.md` alone.
The `vision` recipe collects those three samples in its `alignment-test` section.

## Stage 2. Evidence and metrics

| Document | Feeds |
|---|---|
| `journey` | Pirate metrics, PRD flows, design directions. |
| `metrics` | Tracking plan, roadmap. |
| `hypotheses` | Experiments before and after launch, the decision log. |
| `risks` | Kill criteria for the product and for single features. |

Gate: every hypothesis rated as high risk has an experiment and a decision threshold.

## Stage 3. Company

| Document | Feeds |
|---|---|
| `values` | Brand attributes, tone of voice, hiring. |
| `culture` | How people and agents work in this repository. |

These two documents describe the company, not the product.
The founder writes them once, in their own copy of the template, with `drip values` and `drip culture` before kickoff.
Every repository created from that copy inherits the documents and their journals.

A company document is inherited when it is `complete` and its journal's Decisions hold no confirmation line for the product named in `PRODUCT.md`.
The confirmation line has exactly this form, and `make status` looks for it:

```markdown
- <YYYY-MM-DD> Confirmed for product: <product>. Overrides: <entries, or none>. Source: B<n>.
```

For an inherited document the stage is a confirmation: propose every section as an assumption batch and let the user override per product.
A company document that is not `complete` is interviewed as usual.

Gate: the user confirmed or overrode both documents for this product.

## Stages 4 to 9

Not part of this version of the template.

| Stage | Content |
|---|---|
| 4 | PRD with the full product scope. No cut to an MVP. |
| 5 | Three design and tone-of-voice directions, then the design system and tone of voice. |
| 6 | Stack, data model, packages, architecture, production checklist, tracking plan. |
| 7 | Agent configuration for the chosen stack and real Makefile commands. |
| 8 | `GOAL.md` and the long implementation run. |
| 9 | Change mode after v1.0: feature branches, vision checks, roadmap, retrospective. |
