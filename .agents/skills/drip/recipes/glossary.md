# Recipe: Domain glossary

doc: product/glossary.html
stage: 1
inputs: vision, personas, value-proposition, business-quilt
digest: none

## Purpose

The glossary gives each thing in the domain one name, used the same way in documents, in the interface and in code.
It settles which word wins when two are in use, so that no later document and no implementer has to choose again.
Every later document and the implementation run take their names from it.

## Sections

| id | Title | Done when |
|---|---|---|
| `terms` | Terms | Every inbox item is marked `(used in B<n>)`. Every row has four filled fields: the term, a definition of one sentence, what it must not be confused with (or "nothing"), and the drop it came from. No term appears in two rows. |
| `rejected-terms` | Rejected terms | Every word that the inbox, the input documents or a batch answer use for a thing that `terms` lists under another name has a row with exactly one replacing term from `terms`. A recorded decision that no synonym was found also completes the section. |
| `naming-rules` | Naming rules | At least four rules, each one sentence: the language of terms in the interface, the language of code identifiers, singular or plural, and how a new term is added. |

This document reopens.
When a `term` item arrives in the inbox of a `complete` glossary, the next writer step sets `terms` and the `doc-status` meta back to `draft` and updates the row in `product/index.html`.
The drop named in the inbox item is the new drop that justifies the change.
The glossary returns to `complete` when the item is marked `(used in B<n>)` and that batch holds no pending item.

## Inference

Almost everything in this document is inferred and then confirmed in series mode.
Turn each `term` item in the journal inbox into one proposed row of `terms`, at most five rows per batch.
Build the definition from the wording of the source drop, and suggest the nearest other term as the one it must not be confused with.
Also propose the domain nouns that the inputs use without an inbox item:

- from `vision#audience`, `personas#segments` and `personas#primary-persona`, the names of the groups and of the situations they are in.
- from `value-proposition#alternatives` and `value-proposition#differentiators`, the names of what is offered and of what it replaces.
- from `business-quilt#revenue`, `business-quilt#costs` and `business-quilt#resources-activities-partners`, the names of what is sold, paid for or exchanged.

When a correction in a batch replaces a proposed name, propose the replaced name as a row of `rejected-terms`.
Propose all of `naming-rules` as one batch: the interface language from `language:` in `PRODUCT.md`, English for code identifiers, singular for terms, and the glossary inbox as the way a new term is added.
Ask in drop mode only when two words are used for one thing or one word is used for two things.
Never infer which of two competing words wins, or which of two meanings keeps a word.

## Question bank

### terms

- Opening: Which words of this domain would a newcomer misunderstand in their first week? Use it only when the inbox is empty and the inputs yield no candidate.
- Deepening: You said "<word A>" in <source> and "<word B>" in <source>. Are these one thing or two?
- Deepening: "<word>" stands for <meaning 1> in <source> and for <meaning 2> in <source>. Which meaning keeps the word?
- Deciding: Which of "<word A>" and "<word B>" becomes the one name, given that the customer reads it in the interface?

### rejected-terms

- Opening: Which word for something in this product do you keep correcting when other people use it?
- Deciding: "<word>" loses to "<term>". Is there a place where "<word>" may still appear?

### naming-rules

- Opening: When someone needs a name for a new thing in the product, what should they do before they use it?
- Deepening: Where the interface language is not English, how is a term matched to its code identifier?
- Deciding: Here are the naming rules: "<draft>". Which case do they not cover?

## Rendering

- `terms`: a table with the columns Term, Definition, Not to be confused with and Source, sorted alphabetically by term. A row is `data-kind="assumption"` while it is pending and `data-kind="fact"` once confirmed, with `data-src` naming the batch item. Source shows the drop the term came from, as written in the inbox item.
- `rejected-terms`: a table with the columns Do not use, Use instead and Source.
- `naming-rules`: a list, one rule per item, with the subject of the rule in bold.

If `naming-rules` sets different languages for interface terms and code identifiers, the `terms` table gains a fifth column, Identifier, and every row fills it.

## Challenge

- Two words for one thing, in any document, journal or batch answer. Ask which one stays.
- One word for two things. Ask which meaning keeps the word and what the other is called.
- A definition that runs past one sentence or joins unrelated things. Ask whether it hides two terms.
- A definition that repeats the term or leans on a word that has no row. Ask for plain words.
- The name of a screen, a database table or a technology offered as a domain term. Ask what the customer calls the thing.
- An internal word where the customer has their own. Ask which one appears in the interface.

## Gate

- Every section is `complete` and no assumption is pending.
- The journal inbox holds no item without `(used in B<n>)`.
- Every replacement in `rejected-terms` is a row in `terms`.
- No word in `rejected-terms` appears as a term or inside a definition in `terms`.
- No term in `terms` has two rows, and no two rows share a definition.
