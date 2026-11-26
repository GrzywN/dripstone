---
name: kickoff
description: First run in a repository created from the dripstone template. Collects the setup choices (product name, brief, language, product type, technical level, decision-history mode), writes them to PRODUCT.md and starts the first interview. Use when PRODUCT.md still contains the {{PRODUCT}} placeholder or the user wants to start a new product.
---

# Kickoff

Run this once per repository.
If `PRODUCT.md` no longer contains `{{PRODUCT}}`, say that kickoff already ran, show the setup block and offer the `drip` skill instead.

## 1. Check the repository

Run `make doctor`.
If it fails, show the failures with the fix each one names, and stop until they are resolved.

## 2. Ask the setup form

This is the one place where several questions go into a single turn, because they are quick choices and not product discovery.
Ask them as a numbered list and say that defaults apply to anything left out.

1. Product name, or a working name.
2. The product in one sentence, in the user's own words.
3. Language for product documents and for the interview. Default: the language the user is writing in.
4. Product type: web app, mobile app, API or backend service, CLI or developer tool, browser extension, or other.
5. Technical level:
   - `choose-for-me`: the agent proposes the stack and the user approves it as a whole.
   - `preferences`: the user states what matters, the agent fills in the rest.
   - `dictate`: the user decides layer by layer.
6. Decision history: `commits` keeps decisions in Conventional Commits with an `ADR:` trailer, `files` keeps them as documents in `product/adr/`. Default: `commits`.

Do not ask anything else here.
Everything else belongs to an interview.

## 3. Write the setup

1. In `PRODUCT.md`, set the keys `product`, `language`, `type`, `tech_level` and `decisions`.
   Replace the Brief placeholder with the user's sentence, quoted exactly.
2. In `product/index.html`, replace both `{{PRODUCT}}` placeholders with the product name and the text of the `brief` paragraph with the user's sentence.
3. If the language is not English, set the `lang` attribute of every file in `product/` to the language code.
   Leave headings in English for now.
   The writer translates visible text when it first writes to a document.
4. Create `.agents/sessions/vision.md` from the session format and record the one-sentence brief as drop `D1`, with the section `statement`.
5. Run `make docs-check`.

## 4. Check the company layer

Read the status of `values` and `culture`.
If both are `complete`, tell the user in one sentence that the company documents are inherited and will be confirmed in stage 3.
If they are `empty`, say that stage 3 will cover them.

## 5. Start

Tell the user in two sentences what happens next: the interview runs one question at a time, starting with the vision, and they can pause at any point because every answer is saved.
Then follow the `drip` skill for `vision` and ask its first question.
