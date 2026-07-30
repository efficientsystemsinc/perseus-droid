---
description: Semantic code search — ask the repo where something lives or how it works
argument-hint: <question about the codebase>
---

Answer this codebase question using perseus semantic search: $ARGUMENTS

Run:

```bash
perseus query "<terse noun-phrase form of the question>"
```

Rephrase the question as a terse noun-phrase first (drop "where/how/what", lead with the rarest
structural noun — see the perseus-search skill). The output is ranked `path:line` text with
snippets — read the top hits' files, then answer with `path:line` references. If zero hits (exit 1), retry once with a sharper noun or `-k 15`. If the
repo isn't indexed, run `perseus index &` and tell the user. If perseus errors, report the error
verbatim instead of substituting grep.
