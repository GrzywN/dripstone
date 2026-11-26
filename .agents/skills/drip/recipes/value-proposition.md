# Recipe: Value proposition and positioning

doc: product/value-proposition.html
stage: 1
inputs: vision, personas
digest: none

## Purpose

This document decides why the primary persona would choose this product over what they do today, and in which market category the product competes.
It moves from the customer's side, pains, gains and alternatives, to the product's side, differentiators, one statement of unique value and a positioning statement.
The Business Quilt, the tone of voice and the landing copy read it.

## Sections

| id | Title | Done when |
|---|---|---|
| `pains` | Pains | Three to five pains of the primary persona in ranked order, each with a frequency as a count per period and a severity as a cost in time, money or risk. Each number is labelled fact or hypothesis. |
| `gains` | Gains | Three to five outcomes the persona wants, each stated as a result the persona could observe and tied to one job in `personas#jobs-to-be-done`. |
| `alternatives` | Alternatives today | At least three alternatives that cover a competing product, a workaround and doing nothing, each with one thing it does well and where it falls short against a named pain. |
| `differentiators` | Differentiators | Two to four attributes that no listed alternative has, each tied to the value it creates for the persona and to the pain or gain it addresses. |
| `uvp` | Unique value proposition | One statement of at most two sentences that names the persona, the outcome and the difference. The founder confirmed that no listed alternative could truthfully sign it. |
| `positioning` | Positioning | One positioning statement with all seven slots filled, and one market category with the reason it was chosen and one rejected category. |
| `proof` | Reasons to believe | At least three reasons to believe, each tied to the statement of unique value or to a differentiator, and each labelled as existing evidence with its source or as a hypothesis. |

The positioning statement has the form "For <target> who <need>, <product> is a <category> that <benefit>; unlike <alternative>, it <differentiator>".

## Inference

Run the inference pass from `vision` and `personas`.
From the frustrations in `personas#primary-persona` and the Cost in `vision#problem`, propose candidate pains without a rank.
From the goals in `personas#primary-persona` and the outcomes in `personas#jobs-to-be-done`, propose candidate gains.
From `vision#problem` "Today" and the Today term in `personas#primary-persona`, propose candidate alternatives.
After `pains` is complete, propose the target and need slots of the positioning statement from `personas#ideal-customer` and the top-ranked pain.
Never infer the wording of the statement of unique value or the market category.
Never infer a rank, a frequency, a severity, a differentiator or a piece of evidence.
In a deciding question the engine may assemble a draft from the founder's own quoted words, but it never puts that draft into a batch.

A frequency, a severity or a reason to believe that the founder states from belief is a hypothesis and is forwarded to the `hypotheses` inbox.

## Question bank

### pains

- Opening: Of the frustrations you named for "<primary persona>", which one hurts most?
- Deepening: How often does that happen to one person, per week or per month?
- Deepening: What does one occurrence cost them in time, money or risk?
- Deciding: Here are the pains in order: "<ranked list>". Which one alone would make them pay?

### gains

- Opening: When the job "<main job>" goes perfectly, what does "<primary persona>" have that they did not have before?
- Deepening: What would they notice or measure to know it went well?
- Deciding: Which of these outcomes would they miss most if it were taken away?

### alternatives

- Opening: You said people handle this today by "<quote>". What else do they use or do instead, including nothing at all?
- Deepening: What does "<alternative>" do well enough that people stay with it?
- Deepening: Where exactly does "<alternative>" fail against "<pain>"?
- Deciding: If your product did not exist, which alternative would "<primary persona>" choose?

### differentiators

- Opening: What does your product have that none of these alternatives has?
- Deepening: You said "<attribute>". What does that let "<primary persona>" do that they could not do before?
- Deciding: If "<strongest alternative>" copied this within a year, what would still be different?

### uvp

- Opening: Finish this sentence for "<primary persona>" in your own words: "Only with this product can you ...".
- Deepening: You said "<quote>". Could "<strongest alternative>" put that sentence on its own website without lying?
- Deciding: Here is the statement in your words: "<draft>". What is wrong or missing in it?

### positioning

- Opening: When "<primary persona>" describes the product to a colleague, what kind of thing do they say it is?
- Deepening: That category invites a comparison with "<alternatives in that category>". Is that the comparison you want?
- Deepening: Which category did you consider and reject, and why?
- Deciding: Here is the positioning statement with every slot filled: "<draft>". Which slot is wrong?

### proof

- Opening: Why should "<primary persona>" believe "<statement of unique value>" before trying the product?
- Deepening: Does that exist today, such as a number, a named source or a demonstration, or do you expect it to become true?
- Deciding: Which differentiator has the weakest proof behind it?

## Rendering

- `pains`: a table with the columns Rank, Pain, Frequency and Severity.
- `gains`: a list, each item followed by the job it serves.
- `alternatives`: a table with the columns Alternative, Type, Does well and Falls short. Type is competitor, workaround or doing nothing.
- `differentiators`: a table with the columns Attribute, Value for the persona, Addresses and Missing in.
- `uvp`: one `blockquote` with the statement, then a short paragraph of context.
- `positioning`: one `blockquote` with the positioning statement, then a definition list with the terms Category, Why this category and Rejected category.
- `proof`: a table with the columns Claim, Reason to believe, Status and Source. Status is evidence or hypothesis.

## Challenge

- A pain phrased as a missing feature. Ask what goes wrong for the person because of it.
- "No competition." Doing nothing is always an alternative, so ask what people do today.
- A differentiator that is a feature without a consequence. Ask "so what" until the answer is a value the persona would pay for.
- A statement any competitor could sign, such as "all in one", "easy to use" or "powered by AI". Ask for the claim only this product can make.
- "Better", "faster", "cheaper". Ask for a number and the alternative it is measured against.
- "A new category." Ask what the customer would search for and which budget pays for it.
- Proof that is a promise, such as "users will love it". Label it a hypothesis and ask what evidence would turn it into a fact.

## Gate

- Every section is `complete` and no assumption is pending.
- Every differentiator addresses a listed pain or gain, and the top-ranked pain is addressed by at least one differentiator.
- The statement of unique value and the positioning statement name the same persona, alternative and differentiator as the sections above them.
- The target of the positioning statement matches `personas#primary-persona` and `personas#ideal-customer`.
- No reason to believe is labelled as evidence without a named source, and every hypothesis in this document appears in the `hypotheses` inbox.
- Nothing in `uvp` or `positioning` promises what `vision#anti-scope` refuses.
