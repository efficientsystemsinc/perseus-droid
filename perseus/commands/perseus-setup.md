---
description: Install perseus, sign in, and index the current repo so semantic search works
argument-hint: (no arguments)
---

Set up perseus semantic code search in this repo, end to end. Do each step, verifying as you go:

1. Check `perseus --version`. If the CLI is missing, install it:
   - macOS/Linux: `curl -fsSL https://perseus.computer/install.sh | sh`
   - Windows: `irm https://perseus.computer/install.ps1 | iex`
2. Check auth with `perseus status`. If not signed in, run `perseus login` (it auto-falls back
   to device-code login in headless sessions — show the user the code/URL and wait).
3. Index the repo: run `perseus index` in the background and report progress. If the repo is
   already indexed, skip.
4. Verify with one real query: `perseus query --files-only "main entrypoint"` and
   show the top hits.
5. Suggest `perseus watch` so the index stays fresh while editing (or `perseus hooks install`
   to refresh after commits).

If any step fails, report the exact error — do not silently fall back to grep-based search.
