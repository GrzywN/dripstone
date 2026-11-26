# Session journal format

One journal per document, at `.agents/sessions/<id>.md`.
The journal is the source of truth for what the user said.
It is append-only: entries are never renumbered, rewritten or deleted.

## Template

```markdown
# Session: <id>

status: active
doc: <path from .agents/pipeline.tsv>
mode: drop
drops: 0
batches: 0
pending_assumptions: 0
updated: <YYYY-MM-DD>

## Inbox

## Drops

## Batches

## Decisions

## Open questions

## Parking lot
```

Header keys are plain ASCII, one per line, in this order.
`status` is `active`, `paused` or `closed`.
`mode` is `drop` or `series`.

## A drop

```markdown
### D<n> <YYYY-MM-DD>

Section: <section id>
Q: <the exact question asked>
A: <the user's answer, faithful, with key wording quoted>
Takeaways:
- fact -> <section id>: <what the document gains>
- hypothesis -> hypotheses: <belief that needs evidence>
- term -> glossary: <new domain term and its meaning>
- question: <new open question>
```

Number drops from 1 within a journal.
A drop can feed several sections.
List one takeaway line per item.

## A batch

```markdown
### B<n> <YYYY-MM-DD>

1. [pending] <assumption> (from <session id>#D<n>)
2. [confirmed] <assumption> (from <session id>#D<n>)
3. [corrected] <assumption> (from <session id>#D<n>)
   Correction: <the user's wording>
4. [rejected] <assumption> (from <session id>#D<n>)
```

A batch holds at most five items.
Write it with every item as `[pending]` when you propose it.
Change the markers when the user answers.
The marker is the only part of a journal entry that changes after it is written.

## Inbox

Other sessions forward items here.
Every line has the form `- <kind> from <source>: <text>`.
The source is `<session id>#D<n>` or `<session id>#B<n>.<item>`.
The kinds in use are `hypothesis`, `term`, `metric`, `mapping` and `signal`.
A recipe may define a further kind for what it forwards.

```markdown
- hypothesis from personas#D7: Flat owners will pay monthly rather than per contract.
- term from vision#D2: "handover protocol" means the signed list of meter readings and damages.
```

If the journal you forward to does not exist yet, create it from the template with `status: paused` and add the line.
When this document's session opens, turn inbox items into assumptions for the first batches.
Mark a handled item by appending `(used in B<n>)`.

## Decisions

```markdown
- <YYYY-MM-DD> <decision>. Reason: <why>. Source: D<n>.
```

Record every choice between options, every resolved contradiction, every skipped section and every decision to move on with a gap.

## Open questions and Parking lot

Open questions are things this document still needs.
The parking lot holds threads that belong to another document or to later.
Move a parked thread to the inbox of the journal it belongs to when that journal exists.
