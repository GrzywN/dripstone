# Recipe: Vision and product principles

doc: product/vision.html
stage: 1
inputs: none
digest: VISION.md

## Purpose

The vision is a picture of the future this product is meant to create.
It is the tool for setting priorities and for deciding whether a proposed change belongs in the product.
Every later document and the `vision-check` skill read it through `VISION.md`.

## Sections

| id | Title | Done when |
|---|---|---|
| `statement` | Vision statement | One to three sentences name who benefits, what changes for them and what the world looks like when the product succeeds. No feature is named. |
| `problem` | Problem and why now | The problem is stated with one concrete situation, what people do about it today, what that costs them in time, money or risk, and one reason the timing is right. |
| `audience` | Who it is for | One primary group is named with the situation in which they reach for the product, and at least one group it is explicitly not for. |
| `principles` | Product principles | Three to five principles, each in the form "X over Y", where Y is something a reasonable product could choose instead. Each has one example of a decision it settles. |
| `anti-scope` | What this product will never be | At least three things the product refuses to become, each with the reason. |
| `alignment-test` | Alignment test | Three to five yes or no questions to ask of any proposed change, and three sample changes judged with them: one aligned, one not aligned, one that needed a principle to settle. |

## Inference

The kickoff brief is the only input.
Propose nothing as an assumption before the first drop: this document is the origin of the product's facts.
After `problem` and `audience` exist, the engine may propose candidate wording for `statement` and candidate items for `anti-scope` as assumptions.
Never infer principles.
A principle is a trade-off only the founder can choose.

## Question bank

### statement

- Opening: Imagine the product has worked for three years. What is different in the life of the person who uses it?
- Deepening: You said "<quote>". What would that person no longer have to do?
- Deciding: Here is the statement in your words: "<draft>". What is wrong or missing in it?

### problem

- Opening: Tell me about the last time you saw this problem happen. Who was it and what went wrong?
- Deepening: Why does that happen? Repeat until the root cause is reached.
- Deepening: What do people do about it today, and what does that cost them?
- Deciding: Why is now the right moment, rather than a year ago or a year from now?

### audience

- Opening: Who feels this problem most sharply?
- Deepening: In what situation do they reach for a solution?
- Deciding: Who might look like a customer but is someone you do not want to serve?

### principles

- Opening: Think of a decision where two good options pull apart, such as power against simplicity. Which way does this product lean, and why?
- Deepening: What would you refuse to do even if a paying customer asked for it?
- Deciding: Here are your principles as "X over Y". For each, is Y something a competitor could reasonably choose?

### anti-scope

- Opening: What is this product often mistaken for, that it must not become?
- Deepening: Which popular feature in this category will you never build?

### alignment-test

- Opening: When someone proposes a change, what is the first question you would ask to decide whether it belongs?
- Deepening: Give me one change you would accept at once and one you would reject at once.
- Deciding: Give me a change you are honestly unsure about. Which principle settles it?

## Rendering

- `statement`: one `blockquote` with the statement, then a short paragraph of context.
- `problem`: a definition list with the terms Situation, Today, Cost and Why now.
- `audience`: two lists, "For" and "Not for".
- `principles`: an ordered list. Each item states "X over Y" in bold, followed by the example decision.
- `anti-scope`: a list, each item with its reason.
- `alignment-test`: an ordered list of questions, then a table of sample changes with the columns Change, Verdict and Settled by.

`VISION.md` carries the statement, the principles as one line each, the anti-scope as one line each and the alignment questions.
It carries no examples and no table.

## Challenge

- A statement that names a feature, a technology or a metric. Ask what changes for the person instead.
- "Everyone" or "all companies" as the audience. Ask who feels it most.
- A principle where nobody would choose the opposite, such as "quality over bugs". Ask what is given up.
- "Easy", "fast", "modern", "innovative". Ask for the observable difference.

## Gate

- Every section is `complete` and no assumption is pending.
- A reader with only `VISION.md` reaches the recorded verdict on each of the three sample changes.
- No principle contradicts another without a stated order of precedence.
