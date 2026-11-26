# Recipe: North Star and pirate metrics

doc: product/metrics.html
stage: 2
inputs: vision, business-quilt, journey
digest: none

## Purpose

This document names the one number that shows whether customers receive the value the vision promises, and the input, guardrail and funnel numbers around it.
The product is built at full scope in one run and learning happens through measurement after launch, so every funnel stage must be measurable from the first day.
The tracking plan and the roadmap read this document.

## Sections

| id | Title | Done when |
|---|---|---|
| `north-star` | North Star metric | Exactly one metric with six named fields: name, definition, formula, unit with a time window, the reason it reflects value delivered to the customer, and a target as a number with a date or a number of weeks after launch. |
| `support-metrics` | Support metrics | Two to four input metrics. Each has a definition, a unit with a time window, the lever the team controls and the reason it drives the North Star. |
| `check-metrics` | Check metrics | At least two guardrail metrics, at least one of which protects the customer's experience. Each has a definition, a unit with a time window, a threshold as a number and the action taken when it is crossed. |
| `pirate-funnel` | Pirate funnel | Five rows: acquisition, activation, retention, referral and revenue. Each has the behaviour that counts, a metric with a unit and a time window, and a target as a number with a date or a number of weeks after launch. Activation is one observable event with a time limit. |
| `measurement` | Measurement | One row for every metric in the four sections above, with the source of the number, the events it needs and how often it is read. Every row for a funnel metric says "yes" under From day one. |

## Inference

Turn the items in the `metrics` inbox into candidate metrics: the `metric` lines forwarded from `business-quilt#key-metrics` and the `signal` lines forwarded from `journey#moments-of-truth`.
Propose them as assumptions for `support-metrics`, `check-metrics` or `pirate-funnel`, never for `north-star`.
Propose the behaviour that counts at each funnel stage from `journey#funnel-mapping` and its `mapping` lines in the inbox.
Propose the activation event from the moment of truth in the journey stage mapped to activation.
Propose candidate check metrics from `vision#principles` and `vision#anti-scope`.
After a metric has a definition, propose its formula, its unit and the events it needs as assumptions.
Never infer the North Star, a target or a threshold: ask.
A target or a threshold is the founder's decision and is recorded as a fact.
The belief that a support metric drives the North Star is a hypothesis and also goes to the `hypotheses` inbox.

## Question bank

### north-star

- Opening: Your vision says "<quote>". What could you count that shows one customer received that value once?
- Deepening: How often should one customer receive that value: every day, every week or every month?
- Deepening: Which events count toward "<metric>", and which look similar but must not count?
- Deciding: What number should "<metric>" reach, and by what date?

### support-metrics

- Opening: If "<north star>" had to double, which two or three things would have to happen more often?
- Deepening: What can the team do within two weeks that moves "<input>"?
- Deciding: Here are the inputs: "<list>". If every one of them rose, would "<north star>" have to rise too?

### check-metrics

- Opening: How could the team push "<north star>" up in a way that hurts the customer or the business?
- Deepening: Which number would show that this is happening?
- Deciding: At what value of "<check metric>" do you stop and undo the change?

### pirate-funnel

- Opening: What is the single action after which you would say a new person has received the value for the first time?
- Deepening: Within how much time after the first visit must that action happen to count?
- Deepening: How often does a person with this problem need the product? Use the answer as the retention window.
- Deciding: For "<stage>", what number do you want to see, and by when? Repeat for each stage, one stage per drop.

### measurement

- Opening: For "<metric>", which action in the product or which other record produces the number?
- Deepening: How often will someone read "<metric>" and decide something from it?
- Deciding: Which of these numbers could you not read on the first day after launch?

## Rendering

- `north-star`: a definition list with the terms Name, Definition, Formula, Unit, Why it reflects value and Target.
- `support-metrics`: a table with the columns Metric, Definition, Unit and window, Lever and Link to the North Star.
- `check-metrics`: a table with the columns Metric, Definition, Unit and window, Threshold and Action when crossed.
- `pirate-funnel`: a table with five rows in funnel order and the columns Stage, Behaviour that counts, Metric, Unit and window, and Target.
- `measurement`: a table with the columns Metric, Source, Events needed, Read every and From day one.

Name every source and event in plain words, not as a tool, because the stack is chosen in a later stage.
The rows of `measurement` become events in the tracking plan in a later stage.

## Challenge

- A total that can only go up, such as all sign-ups ever. Ask for a rate or a count per time window.
- Revenue, sign-ups or visits as the North Star. Ask what the customer received.
- More than one North Star. Ask which one wins when they disagree, and move the other to `support-metrics` or `check-metrics`.
- A metric without a unit or without a time window. Ask for both.
- A target without a date, or "grow", "improve" or "healthy". Ask for the number and the date.
- An activation definition with "and" or "or", or a state of mind such as "understands the product". Ask for the one event that can be recorded.
- A support metric the team cannot move within weeks, or one that is the North Star cut by segment. Ask what the team would do on Monday to move it.
- A check metric without a threshold. Ask at what value the team stops.
- "We will add tracking later." Ask what is recorded on the first day after launch.

## Gate

- Every section is `complete` and no assumption is pending.
- There is exactly one North Star, and it is neither revenue nor a count of sign-ups.
- Every metric in the document has a unit, a time window and a row in `measurement`.
- Each of the five funnel stages has a metric that can be read on the first day after launch.
- The activation definition is one event, with no "and" and no "or".
- The behaviour at each funnel stage belongs to a journey stage mapped to it in `journey#funnel-mapping`.
- Every link from a support metric to the North Star is in the `hypotheses` inbox.
