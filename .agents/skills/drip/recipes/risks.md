# Recipe: Pre-mortem and kill criteria

doc: product/risks.html
stage: 2
inputs: vision, business-quilt, hypotheses
digest: none

## Purpose

The pre-mortem assumes the product has already failed and works back to the causes while they are still cheap to prevent.
It ends in kill criteria agreed before launch, so that stopping, pivoting or removing a feature follows a rule and not the mood of the day.
The tracking plan reads its warning signals, and every later decision to stop the product or to remove a feature reads its criteria.

## Sections

| id | Title | Done when |
|---|---|---|
| `pre-mortem` | Pre-mortem | Each of the six groups (market, product, execution, technical, legal, financial) holds at least one cause of failure or a recorded decision that it has none. Each cause is one sentence that names what happened. |
| `top-risks` | Top risks | Five to seven risks in ranked order. Each has a likelihood and an impact rated high, medium or low, an early warning signal that names what is observed and where, a mitigation that names an action, and one owner named as a person or a role. |
| `kill-criteria` | Kill criteria | At least two criteria, one on demand or usage and one on money or time spent. Each has a measure, a number, a calendar date or a number of weeks after a named event, and the consequence: stop or pivot. |
| `feature-kill-criteria` | Feature kill criteria | One rule with four filled fields: the usage measure, the threshold as a number with a unit, the number of weeks after release at which it is checked, and what happens to a feature below the threshold. |

## Inference

Ask the opening question of `pre-mortem` in drop mode before any batch, so that the candidates do not anchor the founder's own causes.
Then propose as candidate causes, at most five per batch, what that answer did not cover:

- from `hypotheses#assumption-map`, each row with high importance and evidence none or weak, restated as the failure that follows if the belief is false.
- from `business-quilt#costs`, each cost driver, restated as the failure that follows if it exceeds its estimate or its ceiling.
- from `vision#problem`, the reason the timing is right, restated as the failure that follows if the timing is wrong.

Sort each candidate into one of the six groups.
For a top risk that comes from a hypothesis, the engine may propose the tracking event in `hypotheses#experiments` as its early warning signal.
Never infer a kill criterion, in `kill-criteria` or in `feature-kill-criteria`: ask.
Never infer the ranking of `top-risks` or an owner.

## Question bank

### pre-mortem

- Opening: It is twelve months after launch and the product has failed. What happened?
- Deepening: Why did that happen? Repeat until the root cause is reached, at most five times.
- Deepening: Nothing so far is about <group>. What went wrong there?
- Deciding: Which of these causes would you bet on as the one that really happens?

### top-risks

- Opening: Which of these causes would do the most damage if it came true?
- Deepening: What is the first thing you could observe, and where, that tells you "<risk>" has started?
- Deepening: What will be done about "<risk>" before that signal appears?
- Deciding: Here are the risks in order, each with its owner. What would you move or reassign?

### kill-criteria

- Opening: Under what conditions would you stop this product even while you still believe in it?
- Deepening: How much money or time may be spent before the product must have proved itself?
- Deepening: You said "<quote>". Which number shows that?
- Deciding: Here are the criteria: "<draft>". If one of them is met on its date, will you act on it?

### feature-kill-criteria

- Opening: A feature has been live for a while and hardly anyone uses it. What happens to it?
- Deepening: How is the use of a feature counted, so that any two features can be compared?
- Deepening: How many weeks after release is that number checked?
- Deciding: Here is the rule: "<draft>". Would you remove your favourite feature under it?

## Rendering

- `pre-mortem`: a definition list with the six groups as terms, in the order market, product, execution, technical, legal, financial, and one `dd` per cause.
- `top-risks`: a table with the columns Rank, Risk, Likelihood, Impact, Early warning signal, Mitigation and Owner.
- `kill-criteria`: a table with the columns Measure, Number, Date and Consequence.
- `feature-kill-criteria`: a definition list with the terms Measure, Threshold, Checked after and Consequence.

Quote the founder's wording of a kill criterion in a `blockquote` above the table where the exact words matter.

## Challenge

- A risk without a warning signal that can be observed, such as "the market may change". Ask what would be seen first and where.
- A risk named as a category, such as "competition" or "regulation". Ask what exactly happens and to whom.
- A kill criterion without a number or without a date. Ask for the missing one.
- A criterion that can be reinterpreted afterwards, such as "not enough traction". Ask for the number that counts as not enough.
- "We will see", "we will monitor it" or "we will be careful" as a mitigation. Ask for the action and the day it starts.
- "The team" or "everyone" as an owner. Ask for one person or one role.
- Every risk rated high on likelihood and on impact. Ask which one gets attention first if only one can.
- A feature exempt from the feature rule because it is a favourite. Ask what makes it different in a way that can be measured.

## Gate

- Every section is `complete` and no assumption is pending.
- Every row of `hypotheses#assumption-map` rated high risk appears as a cause in `pre-mortem` or was rejected in a batch.
- No field of a risk in `top-risks` is empty or deferred.
- Every early warning signal names a measure or an event that can be tracked.
- Every criterion in `kill-criteria` and the rule in `feature-kill-criteria` carry a number and a date or a number of weeks, and each is sourced to a drop.
