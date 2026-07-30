---
name: perseus-search
description: >-
  Find code by meaning, behavior, or responsibility — where X lives, how Y works, what
  handles Z, tests for a feature, the entrypoint for a flow. REACH FOR THIS BEFORE
  grep/rg whenever you're locating code you haven't already pinned to an exact string.
  perseus runs MCTS over a trained planner and returns ranked path:line hits with
  snippets in ~2-5s. Use grep only for exact-symbol sweeps (rename/count) or if perseus errors.
---

# perseus-search — query perseus before you grep

**perseus** (https://perseus.computer) finds code by *meaning and structure*, not string
match. If you're about to `grep`/`rg` to answer "where does … live" or "how is … implemented",
run perseus first — it lands you on the right file before you've read the tree.

If the perseus MCP tools (`query`, `research`, `impact`, `overview`, `path`, `eval`) are
loaded, call them directly. Otherwise the same verbs are on the CLI:

## The command (agent mode)

```bash
perseus query "auth enforcement on the query route"
```

- Default output is ranked `path:line` text with snippets — read it directly, no parsing
  needed. Read the top few hits, then act.
- `--files-only` → bare `path:line` per hit, pipe straight into your next tool.
- `--answer` → also explain the mechanism from the retrieved code (default is locations only).
- `--json` → structured output, only when a tool downstream needs to parse it.
- Exit code is **1 when zero hits** (branch on it), 0 otherwise.
- `-k 15` widens the candidate set if the first pass misses.
- `score` is relative within one query — read down to where it drops off; ignore low hits in an
  unrelated subsystem (that's the planner reaching, not a second home).

**Keep the index fresh:** `perseus index` enrolls a checkout once; `perseus watch` keeps it
fresh as you edit (queries are retrieval-only — they report a stale/missing index, they don't
rebuild it). A stale index is the #1 cause of a bad result.

**Repo not indexed yet?** That's the signal to run `perseus index &` once (background it),
then query — don't fall back to grep for the rest of the session. If perseus is down or
erroring, say so explicitly; a grep is not a substitute.

## Other verbs

- `perseus research "Q1" "Q2" …` — 2-8 linked questions in one shot: per-question hits,
  load-bearing files, cross-question bridges, dependency-ordered reading list.
- `perseus impact <symbol-or-file>` — blast radius of changing it.
- `perseus overview` — one cheap call to orient: entrypoints, key modules, structure.
- `perseus path A B` — how A reaches B through the symbol graph.
- `perseus eval` — what your working diff puts at risk.

## Phrase the query as a terse noun-phrase of *discriminating* words

1. **Lead with the rarest, most structural noun** (`registry`, `reducer`, `tokenizer`,
   `entrypoint`). Cut words that saturate the repo (`chat`, `handler`, `data`, `component`,
   `render`) — they bury the target. Word choice dominates ranking, more than length.
2. **Drop "where/how/what" and the question mark.** Name the thing; don't ask about it.
3. **Don't echo unverified naming** (yours or the user's). A wrong concept word steers ranking
   into the wrong subsystem. Query the behavior you can confirm, not the label you're guessing.
4. **Chasing a split-out sibling file?** Drop the parent module's token so it stops dominating.

| weak (generic / unverified)              | strong (distinctive noun)                   |
| ---------------------------------------- | ------------------------------------------- |
| `memory citation rendering in chat`      | `per-conversation citation source registry` |
| `how does auth work on the query route?` | `auth enforcement on the query route`       |
| `what handles embedder retries?`         | `retry / backoff on failed embed call`      |

Shorter usually wins — but only with specific words. A short query of saturated words ranks
*worse* than a longer one of distinctive nouns. If the first hits look generic, swap in a
sharper noun or add the structural term (`… registry`, `… reducer`) — don't just shorten.

## Use perseus vs grep

- **perseus** — target described by intent: a behavior, responsibility, symbol, a file's role;
  "X implemented / wired up / enforced / configured", "tests for Y", "entrypoint for <flow>".
  Pick the file to edit *before* reading the tree.
- **grep/rg** — you already know the exact symbol/string and want every occurrence (rename,
  count, mechanical sweep), or perseus errored (fall through to rg).
