# Recipe: Core values

doc: product/company/values.html
stage: 3
inputs: none
digest: none

## Purpose

The core values name the behaviour this company keeps even when it costs something, so that the founder, a colleague and an agent settle a hard decision the same way.
The `culture` recipe reads this document, and so do brand attributes, tone of voice and hiring later.
It describes the company, not one product: the founder writes it once in the template, and every product repository created from the template inherits it.

## Sections

| id | Title | Done when |
|---|---|---|
| `values` | The values | Three to five values. Each has a name, a definition as behaviour a colleague could observe, one story of a real occasion when it was lived, and one cost: something the company gives up because of it. |
| `non-values` | What we do not put first | At least two things many companies value that this company deliberately ranks lower, each with the reason. |
| `precedence` | When values collide | All values stand in one order from first to last, and at least one collision between two of them is recorded with the situation, the value that won and what was given up. |
| `decision-examples` | Decisions the values settle | Three decisions, each with the situation, the options, the choice and the one value that settled it, and each marked past or likely. At least one is past, and at least two different values appear. |

## Inference

This recipe has no inputs, so what the engine may propose depends on the state of the document.

First time: the document is empty.
Interview in drop mode.
Propose nothing as an assumption: never infer a value, a non-value, a cost or an order of precedence, not even from the vision or from how the founder talks.
A value is a choice only the founder can make, and a story is a memory only the founder has.

Inherited: the document is `complete` when a new product starts, and the journal's Decisions hold no confirmation line for the product named in `PRODUCT.md`.
The exact form of that line is in `references/pipeline.md`.
For the new product that content is an assumption, because nobody has said it about this product yet.
Do not ask again what the document already answers.
Propose one batch per section in recipe order, with one item per entry: one per value, per non-value, per collision and per decision, and one for the order of precedence.
A section with more than five entries continues in a further batch.
Each item cites the drop or batch item in the entry's `data-src`.
Results follow the engine's rules: a confirmed entry stays, a corrected entry takes the founder's wording, a rejected entry is removed.
The changelog row names every override.
A section that arrives `empty`, or falls below its "done when" after its batch, is interviewed in drop mode as in the first-time situation.
An override changes this repository's copy only.
After the last batch, record under Decisions that the document is confirmed for this product, and name the overridden entries.
A first-time interview records the same decision when it closes, if `PRODUCT.md` names a product.

## Question bank

### values

- Opening: Tell me about a decision that cost the company money, time or a customer, and that you would make again.
- Deepening: You called it "<name>". What would I see someone do on an ordinary working day that shows it?
- Deepening: When did someone last live this value? What happened?
- Deciding: What does this value cost you: what do you turn down, lose or do more slowly because of it?

### non-values

- Opening: What do other companies in your field take pride in that you have decided not to chase?
- Deepening: Why not? What would you have to give up to put it first?
- Deciding: If a strong candidate or an important customer expected this of you, would you still say no?

### precedence

- Opening: Tell me about a moment when two of your values pointed in different directions. What did you do?
- Deepening: You named "<value>" and "<value>". When they pull apart, which one wins?
- Deciding: Here is the order from first to last: "<order>". Which position is wrong?

### decision-examples

- Opening: What was the hardest decision the company made in the last year? Which value settled it?
- Deepening: What were the options, and what spoke for the one you turned down?
- Deepening: Which decision do you expect to face in the next year that the values will have to settle?
- Deciding: Here are three decisions and the value behind each. Would a new colleague who knows only the values reach the same choices?

## Rendering

- `values`: an ordered list with one item per value. Each item states the name in bold, followed by a definition list with the terms Behaviour, Story and Cost.
- `non-values`: a list, each item with its reason.
- `precedence`: an ordered list of the value names from first to last, then a table of collisions with the columns Collision, Wins, Situation and Given up.
- `decision-examples`: a table with the columns Decision, Options, Choice, Settled by and Past or likely.

Quote the founder's own words for a story in a `blockquote` where the exact wording carries the point.

## Challenge

- A value nobody would oppose, such as integrity, quality or customer focus, stated without a cost. Ask what the company gives up for it that a reasonable competitor keeps.
- A value stated as an adjective or a noun. Ask what a person does, in a form someone else could observe.
- A value without a story, or with a story about the future. Ask when it was last lived, and move it to the Parking lot as an aspiration if the founder has no occasion to tell.
- More than five values. Ask which the founder would keep if only three were allowed.
- A value that is an outcome, such as growth or profit. Ask which behaviour is meant to produce it.
- A cost that is no loss, such as "we work harder". Ask what was turned down, lost or delayed.
- A non-value that nobody would defend. Ask for one that a respected company does put first.

## Gate

- Every section is `complete` and no assumption is pending.
- The document holds three to five values, and each one has all four fields.
- The order in `precedence` contains exactly the values in `values`, each once.
- Every decision in `decision-examples` is settled by a value that carries the same name in `values`.
- In a repository whose `PRODUCT.md` names a product, the journal's Decisions hold the line that confirms the document for that product.
