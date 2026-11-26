@AGENTS.md
@PRODUCT.md
@VISION.md

## Claude Code

Skills in `.claude/skills/` are symlinks to `.agents/skills/`.
Edit the files under `.agents/skills/`.

The main thread talks to the user.
Subagents cannot ask the user anything, so they do batch work only.

| Subagent | Delegate when |
|---|---|
| `interviewer` | You need the next best question or the next assumption batch for a document. |
| `writer` | Drops or confirmed assumptions must be merged into a document, the index and the digests. |
| `reviewer` | A document or a stage reaches its gate. |
| `researcher` | The user asks for market, competitor or standards research. Never on your own initiative. |

Only the `writer` changes files in `product/`.

A `SessionStart` hook prints the pipeline status.
Use it to offer the next step in your first reply.

Stage 8 runs as `/goal @GOAL.md` in auto mode.
