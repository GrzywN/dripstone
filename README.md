# dripstone

A GitHub template repository that turns a product idea into a complete product definition, and later into a shipped product, with AI coding agents.

The name comes from the method.
A dripstone is built by single drops, each leaving a little behind.
Here a drop is one question, one answer and one durable record.

## What you get

- An interview that asks one question per turn and never invents an answer.
- Product documents as plain HTML with no build step, in `product/`.
- Three kinds of knowledge kept apart in every document: facts you stated, assumptions the agent inferred and you still have to confirm, and hypotheses only the market can settle.
- A stack-independent Makefile contract, so that agents, hooks and CI call `make verify` whatever the stack turns out to be.
- `AGENTS.md` and `.agents/skills/` as the source of truth for every agent, with a thin Claude Code adapter in `.claude/`.

## Status of this version

Version 0.1.0 covers stages 0 to 3.

| Stage | Content | In this version |
|---|---|---|
| 0 | Kickoff | yes |
| 1 | Strategy: vision, personas, value proposition, Business Quilt, glossary | yes |
| 2 | Evidence: journey, metrics, hypotheses, pre-mortem | yes |
| 3 | Company: core values, culture code | yes |
| 4 | PRD with the full product scope | planned |
| 5 | Design directions, design system, tone of voice | planned |
| 6 | Stack, data model, architecture, production checklist, tracking plan | planned |
| 7 | Agent configuration for the chosen stack | planned |
| 8 | `GOAL.md` and the long implementation run | planned |
| 9 | Change mode after v1.0 | planned |

## Start a product

1. Create a repository from this template with "Use this template" on GitHub.
2. Clone it and run `make doctor`.
3. Open your agent in the repository and run the `kickoff` skill.
   In Claude Code that is `/kickoff`.
4. Answer one question at a time.
   Stop whenever you like: every answer is saved, and `/drip` resumes where you left off.
5. Open `product/index.html` in a browser to read the documents as they grow.

## Fill the company layer once

Core values and the culture code describe your company, not one product.
Fill them in your own copy of the template, before you create products from it:

```
/drip values
/drip culture
```

Every product repository created from that copy inherits both documents.
Stage 3 then only asks you to confirm them, or to override them for that product.
Keep your copy private if you do not want your values to be public.

## Skills

| Skill | Use |
|---|---|
| `kickoff` | First run in a new repository. |
| `drip [document]` | Run or resume the interview for a document. |
| `product-status [document]` | Where things stand and what to do next. |
| `doc-review [document or stage]` | Audit against the recipe and the gate. |
| `vision-check <change>` | Does a proposed change fit the vision? |

## Make targets

| Target | Purpose |
|---|---|
| `make status` | Pipeline progress, read from the documents. |
| `make docs-check` | Consistency of documents, the index and the digests. |
| `make doctor` | Environment and repository health, including the skill symlinks. |
| `make decisions` | Decision history from `ADR:` commit trailers. |
| `make verify` | Every check in order. Fails until stage 7 fills in the stack commands. |

## Layout

```
AGENTS.md            rules for every agent
CLAUDE.md            imports AGENTS.md, adds the Claude Code specifics
PRODUCT.md           setup and digest of the product, always loaded
VISION.md            digest of the vision, always loaded
GOAL.md              contract for the implementation run, written in stage 8
Makefile             the stack-independent contract
scripts/             shell scripts behind the Makefile targets
.agents/
  pipeline.tsv       ordered list of documents
  skills/            canonical skills
    drip/            the interview engine
      references/    pipeline, document format, journal format, recipe format
      recipes/       one recipe per document
  sessions/          interview journals, one per document
  state/             state of long runs
.claude/
  skills/            symlinks to .agents/skills
  agents/            interviewer, writer, reviewer, researcher
  settings.json      permissions and the session-start hook
product/
  index.html         start here
  assets/docs.css    shared stylesheet
  *.html             one file per document
  company/           core values and culture code
```

## Extend it

To add a document, follow "Adding a document" in `.agents/skills/drip/references/recipe-format.md`.
A recipe holds only method: sections, completion criteria, a question bank, inference rules and a gate.
The engine stays the same.

## Windows

The skills in `.claude/skills/` are symlinks.
Enable them before cloning with `git config --global core.symlinks true`.
`make doctor` reports a copied or broken link and the command that fixes it.

## Origin

dripstone grew out of a PRD interview tool built on the proverb "a drop hollows the stone".
The strategy and evidence stages draw on tools described in Jurgen Appelo's "Startup, Scaleup, Screwup" and on common product-discovery practice.
