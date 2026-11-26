# Recipe: Personas, ICP and anti-persona

doc: product/personas.html
stage: 1
inputs: vision
digest: none

## Purpose

This document decides who the product is built for, who it is deliberately not built for, and which jobs those people hire it to do.
Its personas are proto-personas: they are built from the founder's belief, not from research, so the document also tracks which attributes rest on evidence and which are still hypotheses.
The value proposition, the journey and the design directions read it.

## Sections

| id | Title | Done when |
|---|---|---|
| `segments` | Target segments | One to three segments, each with a name, a size signal as a number with a unit and its source, and one reason it matters now. Exactly one is marked primary. |
| `primary-persona` | Primary persona | One proto-persona from the primary segment with a role label, the context of use, at least two goals, at least three frustrations and what they do today. Every attribute is labelled fact or hypothesis. |
| `secondary-personas` | Secondary personas (optional) | One or two further personas, each with a role label, one goal and the one need that differs from the primary persona. Or a recorded decision to skip. |
| `jobs-to-be-done` | Jobs to be done | At least three job statements in the form "When <situation>, I want to <motivation>, so I can <outcome>": at least one functional, one emotional and one social. Exactly one is marked as the main job. |
| `ideal-customer` | Ideal customer profile | Three to five qualifying criteria that can be checked before a first conversation, one buying trigger named as an event, and the roles of who pays and who uses. |
| `anti-persona` | Anti-persona | At least one group that is deliberately not served, each with one observable sign to recognise them and the reason. |
| `validation` | Validation status | The count of persona attributes labelled fact and labelled hypothesis, the number of conversations held with people in the primary segment, and one to three hypotheses named as the first to test. |

## Inference

Run the inference pass from `vision`.
From `vision#audience` "For", propose candidate segments, and the label and context of use of the primary persona.
From `vision#problem` "Today", propose what the primary persona does today.
From `vision#audience` "Not for" and `vision#anti-scope`, propose anti-persona candidates.
Never infer jobs or frustrations: ask.
Never infer a size signal, the buying trigger, who pays or the number of conversations held.

A persona attribute the founder states from belief is a hypothesis and is forwarded to the `hypotheses` inbox.
It is a fact only when the founder names the evidence behind it, such as a conversation, an observation or first-hand experience in that role.
A choice the founder makes, such as which segment is primary or who is not served, is a fact.

## Question bank

### segments

- Opening: Which groups of people or organisations is this product for?
- Deepening: You said "<quote>". Roughly how many of them are there, and where does that number come from?
- Deepening: What has changed for this group that makes it matter now?
- Deciding: If only one of these groups could be won, which one would it be?

### primary-persona

- Opening: Think of one real person who fits "<primary segment>". What are they doing when the need comes up?
- Deepening: What are they trying to achieve in that moment, and what does a good result look like to them?
- Deepening: What annoys them most about how they handle it today? Ask "why" until the root is reached.
- Deciding: Here is the persona in your words: "<draft>". Which lines have you seen or heard yourself, and which are your belief?

### secondary-personas

- Opening: Who else touches the product besides "<primary persona>", such as an approver, an administrator or someone who receives its output?
- Deciding: Does this person need anything the primary persona does not, or can this section be skipped?

### jobs-to-be-done

- Opening: Think of the last time "<primary persona>" was in "<situation>". What were they trying to get done?
- Deepening: How do they want to feel while doing it, and what feeling do they want to avoid?
- Deepening: Who sees the result, and how do they want to be seen by that person?
- Deciding: Here are the jobs as "When ..., I want to ..., so I can ...". Which one would they hire a product for before any other?

### ideal-customer

- Opening: Picture the customer who would say yes fastest. What is true of them that you could check before the first conversation?
- Deepening: What event makes them start looking for a solution this week rather than next year?
- Deciding: Who pays for the product, and is that the same person who uses it day to day?

### anti-persona

- Opening: Who would sign up, look like a good customer and still be a bad fit?
- Deepening: How would you recognise them from the outside, before they cost you time?
- Deciding: What would serving them force the product to become?

### validation

- Opening: How many people in "<primary segment>" have you talked to about this problem, and when was the last conversation?
- Deepening: Which line of the persona would you bet the least money on?
- Deciding: Here are the persona attributes split into facts and hypotheses. Which one is in the wrong column?

## Rendering

- `segments`: a table with the columns Segment, Size signal, Why now and Priority.
- `primary-persona`: a definition list with the terms Label, Context of use, Goals, Frustrations and Today. Goals and frustrations are lists, one claim per item. One `blockquote` with words the founder heard such a person say, if any exist.
- `secondary-personas`: a table with the columns Persona, Goal and Differs from primary. If skipped, one paragraph with the decision and its reason.
- `jobs-to-be-done`: a table with the columns Job statement and Type. The main job is the first row, in bold.
- `ideal-customer`: a list of qualifying criteria, then a definition list with the terms Buying trigger, Pays and Uses.
- `anti-persona`: a table with the columns Who, How to recognise them and Why not served.
- `validation`: one paragraph with the three counts, then a table with the columns Attribute, Kind and Evidence.

## Challenge

- "Everyone" or "all small companies" as a segment. Ask who feels the problem most.
- A segment defined by demographics alone, such as age or company size. Ask for the situation or behaviour that sets the group apart.
- A persona with a fictional biography, such as an invented name, age or hobby. Ask what would change in the product if that detail were different.
- A frustration without an occurrence. Ask for the last time it happened and to whom.
- A job statement that names the product or a feature. A job exists without the product, so ask what the person was trying to achieve before it existed.
- A qualifying criterion that cannot be observed, such as "open to innovation". Ask how it shows on a website, in a job posting or in a first call.
- An anti-persona who simply does not need the product. Ask for someone who would want it and is still turned away.
- "I am the user myself." Record it as evidence from one person and ask how many others were heard.

## Gate

- Every section is `complete`, or `secondary-personas` is skipped with a recorded decision, and no assumption is pending.
- Exactly one segment is primary and the primary persona belongs to it.
- Every claim labelled hypothesis in this document appears in the `hypotheses` inbox.
- A reader can tell an ideal customer from an anti-persona using only the criteria and signs in this document.
- No segment or persona contradicts `vision#audience` "Not for" or `vision#anti-scope`.
