#!/usr/bin/env bash
# MCP entrypoint: self-install the perseus CLI if missing, then serve MCP on stdio.
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"
PERSEUS="$("$DIR/ensure-perseus.sh")" || exit 1
exec "$PERSEUS" mcp
