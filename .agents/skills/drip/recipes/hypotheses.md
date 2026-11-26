# Recipe: Assumptions, hypotheses and experiments

doc: product/hypotheses.html
stage: 2
inputs: vision, personas, value-proposition, business-quilt, journey, metrics
digest: none

## Purpose

This document separates what the founder knows from what the founder only believes, and decides which beliefs must be tested and how.
The product is built at full scope, so learning comes from measuring and not from cutting scope: experiments before the build test demand, and a tracking event tests each belief after launch.
The `risks` recipe, the tracking plan and every later decision to pivot, patch or persevere read it.

## Sections

| id | Title | Done when |
|---|---|---|
| `assumption-map` | Assumption map | Every inbox item is marked `(used in B<n>)`, and every element marked `data-kind="hypothesis"` in the input documents has a row or a rejected batch item. Each row has a risk type (value, usability, feasibility or business viability), an importance (high, medium or low) and an evidence level (none, weak or strong), confirmed by the founder. Each risk type has at least one row or a recorded decision that it has none. |
| `hypotheses` | Hypotheses | Every row of `assumption-map` rated high risk has one statement in the form "We believe <persona> will <behaviour> because <reason>. We are right if <metric> reaches <threshold> within <time>." The threshold is a number with a unit and the time is a number of days or weeks. |
| `experiments` | Experiments | Every statement in `hypotheses` has one experiment with six filled fields: method, sample as a count, duration in days or weeks, decision threshold as a number, cost in money or hours, and the tracking event that tests the belief after launch. |
| `decision-log` | Decision log | One confirmed rule states when a decision is due: the event that triggers it and the number of days allowed to record it. The log starts with zero entries, and zero entries do not keep the section open. |

A row is rated high risk when its importance is high and its evidence is none or weak.
Importance is high when the product fails if the belief is false, medium when a part of it must change, and low when nothing must change.
Evidence is none when there is only opinion, weak when it rests on what people said, and strong when it rests on what people did.

## Inference

The whole `assumption-map` is proposed in series mode, and the founder confirms or corrects every rating.
Start with the journal inbox and with every element marked `data-kind="hypothesis"` in the six input documents.
Propose each as one row with a suggested risk type, importance and evidence level, at most five rows per batch, the rows you rate most important first.
Merge duplicates into one row and keep every source.
Then propose the beliefs that the inputs rest on without stating them:

- from `vision#problem`, that the problem occurs often enough and costs enough for people to act on it.
- from `personas#primary-persona` and `business-quilt#channels`, that the primary group exists in the described situation and can be reached.
- from `value-proposition#alternatives` and `value-proposition#differentiators`, that people prefer the offer to what they do today.
- from `business-quilt#revenue` and `business-quilt#costs`, that people pay the stated price and that it covers the cost of serving them.
- from `journey#stages`, that people move from each stage to the next.

Suggest high importance for the hypotheses that `personas#validation` names as the first to test.
Suggest strong evidence only when a drop records behaviour that someone observed.
For a row rated high risk, the engine may propose as assumptions for its statement the persona from `personas`, the behaviour, the reason and a metric defined in `metrics#pirate-funnel` or `metrics#support-metrics`.
For its experiment it may propose the cheapest method that can run before the build and a tracking event from the events listed in `metrics#measurement`.
Never infer a threshold, in `hypotheses` or in `experiments`.
Never infer a decision or the rule for when a decision is due.

## Question bank

### assumption-map

- Opening: Which belief about your customers have you never seen confirmed by what they do? Use it when the inbox and the inputs yield nothing, and again after the last batch.
- Deepening: For "<belief>", what have you seen so far: nothing, what people said, or what people did?
- Deepening: If "<belief>" turned out to be false, would the product fail, change in part or carry on?
- Deciding: Here is the map with <n> beliefs rated high risk. Which belief that worries you is not on it?

### hypotheses

- Opening: Take "<belief>". If it is true, what will <persona> do that can be counted?
- Deepening: Which metric from the metrics document shows that behaviour?
- Deepening: Within how many weeks should the behaviour show?
- Deciding: What value must <metric> reach in that time for you to say you were right?

### experiments

- Opening: What is the cheapest way to see "<hypothesis>" hold or fail before anything is built: conversations, a landing page or delivering the service by hand?
- Deepening: How many people must take part before you trust the result?
- Deepening: After launch, which single event in the product shows this belief holding or failing?
- Deciding: Which result, written down before the test starts, makes you change course?

### decision-log

- Opening: What ends an experiment: reaching the sample, reaching the duration, or whichever comes first?
- Deepening: Once an experiment has ended, how many days do you allow yourself to decide between Pivot, Patch and Persevere?
- Deciding: Here is the rule in your words: "<draft>". Is this the moment a decision is due?

## Rendering

- `assumption-map`: a table with the columns Belief, Risk type, Importance, Evidence and Source, with the rows rated high risk first. A row is `data-kind="assumption"` while its rating is pending and `data-kind="hypothesis"` once the founder confirmed it. Source lists the drops the belief came from.
- `hypotheses`: an ordered list. Each item starts with a label `H<n>` in bold that is never reused, then the statement in the fixed form, then the belief it tests. For a feasibility or business viability belief, <persona> may be the team, a supplier or the system.
- `experiments`: a table with the columns Hypothesis, Method, Sample, Duration, Decision threshold, Cost and Tracking event. Hypothesis holds the `H<n>` label.
- `decision-log`: one paragraph with the rule, then a table with the columns Date, Hypothesis, Decision, Evidence and What changed. The table body stays empty until the first decision.

Decision is one of three words.
Pivot changes the audience, the problem or the business model.
Patch changes one part of an earlier document and keeps the direction.
Persevere changes nothing.
A decision is recorded only from a drop in which the founder states it and names the evidence.
The same writer step updates the Evidence of the belief in `assumption-map`.
A change to another document is made in that document's own session, with a new drop.

## Challenge

- A belief that cannot turn out false, such as "users want a good experience". Ask what observation would disprove it.
- A statement without a number, or a threshold proposed after the result is known. Ask for the number before the test starts.
- What people said they would do, offered as strong evidence. Rate it weak and ask what they did.
- Page views, likes or compliments as the measure. Ask for an act that costs the person time, money or reputation.
- An experiment that needs the finished product while a conversation, a landing page or a concierge test could answer first. Ask what could be learned this week.
- A metric that `metrics` does not define. Ask which defined metric moves, or record an open question.
- A proposal to learn by building less or by shipping a smaller version first. The scope is not the lever here: ask what would be measured instead.
- Every row rated high. Ask which single belief ends the product if it is false.

## Gate

- Every section is `complete` and no assumption is pending.
- Every row of `assumption-map` rated high risk has a statement in `hypotheses` and an experiment with a decision threshold in `experiments`. This is the stage 2 gate.
- Every threshold is a number with a unit and a time limit, and it is sourced to a drop.
- Every experiment names a tracking event.
- Every entry in `decision-log`, if there is one, has a date, the evidence and what changed.
