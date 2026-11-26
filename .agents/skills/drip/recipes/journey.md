# Recipe: Customer journey

doc: product/journey.html
stage: 2
inputs: personas, value-proposition
digest: none

## Purpose

The journey map describes the ideal experience of one persona, from first awareness to habit and referral, and marks the few moments that decide whether it works.
It lets the team decide where the product must be excellent and where today's alternatives leave room.
The `metrics` recipe reads its funnel mapping, and the PRD flows and the design directions read its stages.

## Sections

| id | Title | Done when |
|---|---|---|
| `scope` | Scope | Four named fields are filled: one persona, one scenario, the trigger that starts the journey and the state that ends it. |
| `stages` | Stages | Five to nine ordered stages run from first awareness to habit and referral. Each stage has a goal, at least one action, at least one touchpoint, one thought or feeling, and at least one pain point or the entry "none". |
| `moments-of-truth` | Moments of truth | Two to five moments, each tied to one stage, each with what must go right and one signal that a person or a system can observe. |
| `emotional-curve` | Emotional curve | Every stage has a score from -2 to +2. One high point and one low point are named, each with its stage and its cause. |
| `gaps` | Gaps in today's alternatives | At least three rows. Every stage that holds a moment of truth or the low point has a row with the alternative used today, how it fails the person and what this product does instead. |
| `funnel-mapping` | Funnel mapping | Every stage is mapped to exactly one of acquisition, activation, retention, referral and revenue. Each of the five has at least one stage. The mapping is in the `metrics` inbox. |

## Inference

Propose `scope` from `personas#primary-persona` as an assumption batch: the persona, the scenario and the trigger.
Propose the first candidate stages from `personas#jobs-to-be-done` and `value-proposition#alternatives`, in batches of up to five stages.
After the user has walked through the journey, propose per stage the actions and touchpoints the user already named.
Propose the alternative used today at each stage of `gaps` from `value-proposition#alternatives`.
After `stages` is complete, propose `funnel-mapping` as assumption batches.
Never infer thoughts, feelings, scores or which moments are moments of truth: ask.
What the user has watched a real person do or heard them say is a fact.
What the user believes the person thinks or feels is a hypothesis and also goes to the `hypotheses` inbox.

## Question bank

### scope

- Opening: What happens in this person's day right before they first realise they need something like this?
- Deepening: You said "<quote>". Is that the first moment they could hear about the product, or does the story start earlier?
- Deciding: What is the person doing when you would say the journey has fully worked?

### stages

- Opening: Walk me through what this person does from "<trigger>" to "<end state>", one step after another.
- Deepening: At "<stage>", what is the person trying to get done? Repeat for actions, touchpoints and pain points, one field per drop.
- Deepening: What does the person say to themselves at "<stage>"?
- Deciding: Here are the stages in order: "<list>". Which one is missing, or which two are really one?

### moments-of-truth

- Opening: At which point in this journey does the person decide whether to stay or to walk away?
- Deepening: What exactly must go right at "<moment>" for them to continue?
- Deepening: If "<moment>" went wrong, what would the person do next?
- Deciding: What could you observe that tells you "<moment>" went right?

### emotional-curve

- Opening: Which moment of the whole journey would the person tell a friend about?
- Deepening: Where is the person closest to giving up?
- Deepening: What exactly happens just before the feeling at "<stage>"?
- Deciding: Give each stage a score from -2 for the worst feeling to +2 for the best.

### gaps

- Opening: At "<stage>", what does the person use or do today?
- Deepening: Where exactly does that let them down?
- Deciding: What does this product do at that point instead?

### funnel-mapping

- Opening: Which stage is the first one where the person receives the value itself, not the promise of it?
- Deepening: At which stage does money change hands?
- Deciding: Here is each stage with its funnel stage: "<mapping>". Which one would you move?

## Rendering

- `scope`: a definition list with the terms Persona, Scenario, Starts when and Ends when.
- `stages`: one `h3` per stage in order, each followed by a definition list with the terms Goal, Actions, Touchpoints, Thoughts and feelings, and Pain points. Each `dd` carries its own claim label, because the fields of one stage come from different drops.
- `moments-of-truth`: a table with the columns Moment, Stage, What must go right and Signal.
- `emotional-curve`: a table in stage order with the columns Stage, Score and Cause, then a definition list with the terms High point and Low point.
- `gaps`: a table with the columns Stage, Today, Where it fails and What we do instead.
- `funnel-mapping`: a table in stage order with the columns Journey stage and Funnel stage.

When `funnel-mapping` is confirmed, forward it to the `metrics` inbox as one line per journey stage that starts with `mapping from journey#D<n>:`, or with `mapping from journey#B<n>.<item>:` for a confirmed batch item.
Forward every signal in `moments-of-truth` to the `metrics` inbox as a line that starts with `signal from journey#D<n>:`.

## Challenge

- "Users" or two personas blended into one journey. Ask whose journey this is.
- A stage named after a screen or a feature. Ask what the person is trying to get done there.
- A journey that starts at sign-up. Ask what happened before the person knew the product existed.
- A journey that ends at purchase or first use. Ask about the tenth use and about telling someone else.
- The company's process in place of the person's experience, such as "we onboard them". Ask what the person does.
- "Happy", "frustrated" or "delighted" without a cause. Ask what happened just before.
- "Smooth" or "seamless" for the whole journey. Ask where a person is most likely to give up.
- More than five moments of truth. Ask which failure the person would not forgive.
- A signal nobody can observe, such as trust. Ask what the person does that shows it.
- A funnel stage with no journey stage. Ask what the person does at that point and add the stage.

## Gate

- Every section is `complete` and no assumption is pending.
- The persona in `scope` is the primary persona in `personas`, or a decision records why it is another one.
- Every moment of truth names a stage that exists in `stages`.
- The stage mapped to activation holds a moment of truth.
- The high point and the low point each name a stage and a cause, and the low point has a row in `gaps`.
- The `metrics` inbox holds one `mapping` line per journey stage and one `signal` line per moment of truth.
