# Recipe: Culture code

doc: product/company/culture.html
stage: 3
inputs: values
digest: none

## Purpose

The culture code states how this company works day to day, so that a new colleague or an AI agent can act the way the founder would without asking.
People and agents who work in this repository read it, and hiring reads it later.
It describes the company, not one product: the founder writes it once in the template, and every product repository created from the template inherits it.

## Sections

| id | Title | Done when |
|---|---|---|
| `how-we-work` | How we work | The default mode is named as asynchronous or synchronous, with the cases that use the other mode. A normal week is listed as its fixed points, each with a day and a purpose. The expected response time to a colleague is a number with a unit. |
| `how-we-decide` | How we decide | At least three kinds of decision are listed, each with the role that decides. One rule states how a disagreement ends and who has the last word. The place where decisions are recorded and the role that records them are named. |
| `quality-bar` | Quality bar | "Done" is a list of at least three checks that a person or an agent can answer with yes or no. At least two standards are named that are never traded for speed, each with what moves instead: the date or the scope. |
| `working-with-agents` | Working with AI agents | At least three actions agents take on their own and at least three that need human approval, each approval with the role that gives it. One review rule names who reviews agent work, at what moment and what is checked. |
| `communication` | Communication | Tone is stated as at least two rules a reader could check against a message. Every channel in use is listed with its purpose and expected response time. Bad news has one rule: who is told, through which channel and within how many hours. |
| `stories-and-rewards` | Stories and rewards | At least two stories the company tells about itself, each with the behaviour it teaches. At least two behaviours that get praised or rewarded, each with the form the reward takes. At least one behaviour that is not tolerated from anyone. |
| `hiring-signals` | Hiring signals (optional) | At least three signals to look for and at least two disqualifiers, each with the value in `values` it derives from and how it is observed in an interview or in trial work. |

## Inference

The input is `values`, and what the engine may propose depends on the state of this document.

First time: the document is empty.
When `values` is `complete`, propose candidates for two sections as assumptions, and when it is not, propose nothing.
For `quality-bar`, draw candidate standards from the behaviour and the cost of each value in the `values` section of `values`, and from `precedence` where it ranks speed against another value.
For `hiring-signals`, draw candidate signals from the behaviour of each value in the `values` section of `values`, and candidate disqualifiers from the opposite of that behaviour.
Ask everything else in drop mode: never infer a rhythm, who decides, what agents may do, a channel, a story or a reward.

Inherited: the document is `complete` when a new product starts, and the journal's Decisions hold no confirmation line for the product named in `PRODUCT.md`.
The exact form of that line is in `references/pipeline.md`.
For the new product that content is an assumption, because nobody has said it about this product yet.
Propose one batch per section in recipe order, with one item per rule, row or story the section holds, and continue a section with more than five entries in a further batch.
Each item cites the drop or batch item in the entry's `data-src`.
Results follow the engine's rules: a confirmed entry stays, a corrected entry takes the founder's wording, a rejected entry is removed.
The changelog row names every override, and an override changes this repository's copy only.
A section that arrives `empty`, or falls below its "done when" after its batch, is interviewed as in the first-time situation.
After the last batch, record under Decisions that the document is confirmed for this product, and name the overridden entries.
A first-time interview records the same decision when it closes, if `PRODUCT.md` names a product.

`AGENTS.md` already holds the rules agents follow in this repository.
`working-with-agents` records the founder's intent in human terms, so it is asked and never copied from `AGENTS.md`.
Compare every answer in that section with `AGENTS.md`, and record each conflict as an open question in the journal and in the document, with both statements quoted.
Treat an answer in `how-we-decide` that conflicts with how `AGENTS.md` records decisions the same way.
Never edit `AGENTS.md` from this session.

## Question bank

### how-we-work

- Opening: Walk me through last week. What happened on which day, and what was done together and what alone?
- Deepening: When someone needs an answer from a colleague, how long do they normally wait?
- Deciding: Is the default to write it down and wait, or to talk at once? When is the other mode used?

### how-we-decide

- Opening: Tell me about the last decision people disagreed on. How did it end?
- Deepening: Which decisions can anyone make alone, and which are reserved for one role?
- Deciding: Where would I find that decision written down today, and who wrote it?

### quality-bar

- Opening: Think of the last piece of work you sent back. What was missing?
- Deepening: You said "<quote>". How would someone check that with a yes or a no before handing work over?
- Deciding: The deadline is tomorrow and the work fails one of these checks. Which standards hold anyway, and what moves: the date or the scope?

### working-with-agents

- Opening: What do you want an AI agent to do on its own, without asking anyone?
- Deepening: What must an agent never do before a person has approved it, and who is that person?
- Deepening: Who looks at an agent's work, at what moment, and what do they check?
- Deciding: Here is what agents do alone and what needs approval: "<lists>". What should move from one list to the other?

### communication

- Opening: Tell me about the last piece of bad news in the company. Who heard it first, through which channel and how soon?
- Deepening: Which channels do you use, and what belongs in each?
- Deepening: What would sound wrong in a message here, from a person or from an agent?
- Deciding: When something breaks, who must know, and within how many hours?

### stories-and-rewards

- Opening: Which story about the company do you tell a new person in their first week?
- Deepening: Who was praised last, for what exactly, and in what form?
- Deciding: What behaviour would you not tolerate even from your best performer?

### hiring-signals

- Opening: Think of the best person you have worked with. What in the first conversation predicted it?
- Deepening: Which value does that signal come from, and how would you observe it in an interview or in trial work?
- Deciding: What would make you say no to a candidate with excellent skills?

## Rendering

- `how-we-work`: a definition list with the terms Default mode, Exceptions and Response time, then a table of the week with the columns Day, Fixed point and Purpose.
- `how-we-decide`: a table with the columns Decision, Decided by and Recorded in, then one paragraph with the disagreement rule.
- `quality-bar`: a list of checks titled "Done means", then a table with the columns Standard and What moves instead.
- `working-with-agents`: two lists, "On their own" and "Needs approval" with the approving role, then a definition list with the terms Reviewer, When and Checks.
- `communication`: a list of tone rules, a table with the columns Channel, Used for and Response time, then a definition list for bad news with the terms Who is told, Channel and Within.
- `stories-and-rewards`: one `blockquote` per story, each followed by a paragraph on the behaviour it teaches, then two lists, "Rewarded" and "Not tolerated".
- `hiring-signals`: a table with the columns Signal, Look for or disqualifies, From value and Observed by.

## Challenge

- "Flexible", "pragmatic", "transparent", "high standards", "open communication". Ask for the rule, the number or the last occasion.
- A week described as it should be. Ask what happened last week.
- "We decide together" or "by consensus". Ask who has the last word when the group does not agree.
- "Agents can do anything" or "agents are always supervised". Ask for one action on each side of the line.
- A rewarded behaviour that contradicts a value or the order in `precedence`. Quote both and ask the founder to decide.

## Gate

- Every section is `complete` and no assumption is pending. `hiring-signals` may instead be skipped with a recorded decision.
- No standard in `quality-bar` and no signal in `hiring-signals` contradicts a value or the order of precedence in `values`.
- Every conflict between `working-with-agents` or `how-we-decide` and `AGENTS.md` is listed under Open questions, and this session did not change `AGENTS.md`.
- In a repository whose `PRODUCT.md` names a product, the journal's Decisions hold the line that confirms the document for that product.
