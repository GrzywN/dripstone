---
name: vision-check
description: Judges whether a proposed change, feature, request or idea fits the product vision, using VISION.md. Returns aligned, not aligned or not covered, with the principle that settles it. Use whenever the user proposes or asks about adding, changing or removing something in the product, and before any change enters the roadmap or a feature branch.
---

# Vision check

Argument: the proposed change, in the user's words.

## Steps

1. Read `VISION.md`.
   If its status is not `complete`, say so and stop: a vision that is not finished cannot judge a change.
2. Restate the change in one sentence and name who it serves.
3. Apply each alignment question from `VISION.md` to the change and note the answer.
4. Check the change against every item under Never.
5. If the questions disagree, find the principle that settles the conflict and apply its "X over Y".
6. Give the verdict.

## Verdicts

| Verdict | When |
|---|---|
| aligned | The alignment questions pass and no item under Never applies. |
| not aligned | An item under Never applies, or a principle decides against the change. |
| not covered | The vision has nothing that settles it. |

## Answer format

```markdown
**Verdict: <aligned | not aligned | not covered>**

Change: <one sentence>
Serves: <persona or group>
Settled by: <the alignment question, principle or Never item, quoted from VISION.md>
Reasoning: <two or three sentences>
If accepted, it touches: <documents that would need a new drop>
```

## Rules

- Judge from `VISION.md` alone.
  Open `product/vision.html` only to quote an example.
- Do not weigh effort or cost.
  The check answers whether the change belongs, not whether it is cheap.
- Do not stretch a principle to make a change fit.
  When nothing settles it, the verdict is `not covered`.
- On `not covered`, propose one question for the `vision` session that would settle this kind of change in future, and offer to ask it with the `drip` skill.
- A verdict does not change any document.
  An accepted change enters the documents through drops like everything else.
