# Recipe: Business Quilt

doc: product/business-quilt.html
stage: 1
inputs: vision, personas, value-proposition
digest: none

## Purpose

This document decides how the business creates, delivers and captures value, and how that model is expected to change over time.
It is inspired by Jurgen Appelo's Business Quilt, which blends the Lean Canvas and the Business Model Canvas and adds a time dimension, and it does not reproduce the original layout.
Metrics, hypotheses and risks read it.

## Sections

| id | Title | Done when |
|---|---|---|
| `customer-segments` | Customer segments | Every segment from `personas#segments` is listed as paying, using or both, and exactly one is named as the main source of revenue. |
| `problem-and-solution` | Problem and solution | One to three problems, each paired with a solution in one sentence that lists no features, and with the alternative it replaces. |
| `channels` | Channels | At least two channels, each with the step it serves (find, buy or receive) and an expected cost or effort as a number with a unit. Exactly one is marked primary. |
| `customer-relationships` | Customer relationships | Onboarding, support and retention each have one named mode (self-service, automated, personal or community) and who or what delivers it. |
| `revenue` | Revenue | At least one revenue stream with who pays, the pricing model, at least one price point as a number with a currency and a unit, and what the price was compared with. |
| `costs` | Costs | At least four cost drivers, each marked fixed or variable, with an estimate or an accepted ceiling as an amount per period or per unit. Infrastructure and AI usage each have a row. The cost of serving one customer for one month is stated in the currency of the price point. |
| `resources-activities-partners` | Resources, activities and partners | At least two key resources, at least two key activities, and every partner the model depends on with what it provides and what happens if it is lost, or a recorded statement that there is none. |
| `unfair-advantage` | Unfair advantage | One advantage with the reason a funded competitor could not copy or buy it within 12 months, marked as held today or to be built. Or a recorded decision that none exists yet. |
| `key-metrics` | Key metrics | Three to five candidate metrics, each tied to the section it measures and forwarded to the `metrics` inbox. No target is set here. |
| `timeline` | Timeline | Three horizons, now, next and later, each with a time span in months and what is true of segments, channels, revenue and costs. Each transition names the event that triggers it, and no cell defers a feature. |

## Inference

From `personas#segments` and the Pays and Uses terms in `personas#ideal-customer`, propose `customer-segments`.
From `vision#problem`, the top-ranked rows of `value-proposition#pains`, `value-proposition#uvp` and `value-proposition#alternatives`, propose `problem-and-solution`.
From `value-proposition#differentiators` and `value-proposition#proof`, propose candidates for `unfair-advantage`.
After `channels` and `revenue` exist, the engine may propose candidate metrics, and after every other section is complete it may propose the Now column of `timeline`.
Never infer a revenue stream, a pricing model, a price point, a cost driver, a cost figure, a channel or a partner.
A price or a cost figure the founder has not yet observed is a hypothesis and is forwarded to the `hypotheses` inbox.
Forward each candidate metric to the `metrics` inbox as a line that starts with `metric from business-quilt#D<n>:`, or with `metric from business-quilt#B<n>.<item>:` for a confirmed batch item.

## Question bank

### customer-segments

- Opening: Which of the segments "<segments>" brings in money, and which only uses the product?
- Deciding: Which one segment does the business depend on most for revenue?

### problem-and-solution

- Opening: In one sentence and without listing features, how does the product solve "<top-ranked pain>"?
- Deciding: Here are the problem and solution pairs: "<draft>". Which pair would a customer not recognise as their own?

### channels

- Opening: How does "<primary persona>" get from "<buying trigger>" to paying for the product, step by step?
- Deciding: What does it cost in money or hours to win one customer through "<channel>"?

### customer-relationships

- Opening: What happens between a customer's first payment and their first success with the product, and who or what does that work?
- Deciding: When a customer gets stuck or goes quiet, what brings them back: a person, an automated message, a community or nothing?

### revenue

- Opening: What exactly does a customer pay for, and in which unit: per user, per use, per period or per result?
- Deepening: What number goes on the price tag, and what did you compare it with to arrive at it?
- Deciding: Can "<who pays>" spend "<price>" without asking anyone for approval?

### costs

- Opening: What do you pay for every month whether or not anyone uses the product?
- Deepening: What grows with every customer or every use, such as infrastructure, AI usage, payment fees or support time?
- Deciding: Against a price of "<price>", what is the most you accept to spend on infrastructure and AI usage for one customer per month?

### resources-activities-partners

- Opening: What must the business own, and what work must happen every week, to keep the promise "<statement of unique value>"?
- Deciding: Which outside company could stop the business by changing its terms, and what would you do then?

### unfair-advantage

- Opening: What do you have that a well-funded competitor could not copy or buy within a year?
- Deciding: Is that an advantage you hold today, or one you intend to build?

### key-metrics

- Opening: Which number would tell you within a week that this business model is working?
- Deciding: Here are the candidates, one per part of the model: "<list>". Which part has no number watching it?

### timeline

- Opening: Once this model works, what do you expect to change first: the segments, the channels, the pricing or the costs?
- Deciding: What event, such as a customer count, a revenue level or a date, moves the business from "<horizon>" to the next one?

## Rendering

- `customer-segments`: a table with the columns Segment, Pays, Uses and Role in revenue.
- `problem-and-solution`: a table with the columns Problem, Solution and Replaces.
- `channels`: a table with the columns Channel, Step, Cost or effort and Primary.
- `customer-relationships`: a definition list with the terms Onboarding, Support and Retention.
- `revenue`: a table with the columns Stream, Who pays, Pricing model, Price point and Compared with.
- `costs`: a table with the columns Cost driver, Fixed or variable and Estimate or ceiling, then one paragraph with the cost of serving one customer for one month.
- `resources-activities-partners`: two lists, "Resources" and "Activities", then a table with the columns Partner, Provides and If lost.
- `unfair-advantage`: one paragraph with the advantage and whether it is held today, then one paragraph with why it is hard to copy.
- `key-metrics`: a list, each item followed by the section it measures.
- `timeline`: a table with the columns Aspect, Now, Next and Later, and the rows Time span, Segments, Channels, Revenue, Costs and Trigger to move on.

## Challenge

- An answer that sorts features into now and later. The product is built at full scope in one run, so `timeline` is about how the business model changes: ask for that instead.
- "We will work out pricing later", "free", or a price without a currency and a unit. Ask for one complete price point as a hypothesis, or for who pays instead.
- "Word of mouth", "viral" or "social media" as a channel. Ask for the first concrete action and what it costs.
- A cost list that leaves out AI usage, infrastructure or the founder's own time.
- An advantage that is a feature, passion or being first. Ask what stops a funded competitor.
- A metric that can only go up, or a metric with a target. Ask which decision changes when it moves, and leave targets to `metrics`.

## Gate

- Every section is `complete` and no assumption is pending.
- Every segment, persona and alternative named here carries the same name as in `personas` and `value-proposition`.
- Every revenue stream names a paying segment from `customer-segments`, and every paying segment is reached by at least one channel.
- Every candidate metric appears in the `metrics` inbox and every hypothesis in the `hypotheses` inbox.
