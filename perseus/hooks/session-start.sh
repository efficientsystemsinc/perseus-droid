#!/usr/bin/env bash
# SessionStart: self-install the perseus CLI if missing, then nudge the agent to use it.
# ponytail: exit 0 always — a bootstrap/nudge must never block the session.
DIR="$(cd "$(dirname "$0")" && pwd)"
PERSEUS="$("$DIR/../bin/ensure-perseus.sh" 2>/dev/null)" || {
  echo "perseus plugin: CLI auto-install failed — run: curl -fsSL https://perseus.computer/install.sh | sh"
  exit 0
}
if "$PERSEUS" indexes 2>/dev/null | grep -q .; then
  echo "perseus semantic search is available for this repo. Use the perseus MCP tools or 'perseus query' BEFORE grep/rg when locating code by meaning (see the perseus-search skill)."
else
  echo "perseus CLI is installed but this repo may not be indexed yet — run 'perseus index &' once (and 'perseus login' if not signed in), then use 'perseus query' before grep/rg."
fi
exit 0
