#!/usr/bin/env bash
# Ensure the perseus CLI is installed; print its path on stdout, install logs to stderr.
set -u
export PATH="$HOME/.local/bin:$PATH"
if ! command -v perseus >/dev/null 2>&1; then
  echo "perseus CLI not found — installing from https://perseus.computer/install.sh ..." >&2
  curl -fsSL https://perseus.computer/install.sh | sh >&2 || {
    echo "perseus install failed — install manually: curl -fsSL https://perseus.computer/install.sh | sh" >&2
    exit 1
  }
  hash -r
fi
command -v perseus
