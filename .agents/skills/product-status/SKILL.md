---
name: product-status
description: Shows how far the product definition has progressed across the pipeline and recommends the single next step. Use when the user asks where things stand, what is left, what to do next, or returns to the repository after a break.
---

# Product status

Argument: an optional document id for a detailed view.

## Overview

1. Run `make status` and show its output as a table of stage, document and status.
2. For every document that is `draft`, read its journal header and add the number of drops and pending assumptions.
3. Recommend exactly one next step:
   - kickoff has not run: the `kickoff` skill.
   - a document has pending assumptions: the `drip` skill for that document, in series mode.
   - otherwise: the `drip` skill for the first document that is not `complete`.
   - a stage just became complete: the `doc-review` skill for that stage.

## Detail for one document

1. Read the document and its journal.
2. List each section with its status and, for `empty` and `draft` sections, what its "done when" still requires.
3. List pending assumptions, open questions and parked threads.
4. Give the date of the last drop.

This skill is read-only.
It never changes a document, a journal or the index.
