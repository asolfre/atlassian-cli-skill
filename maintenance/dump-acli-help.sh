#!/usr/bin/env bash
# Writes the --help text of every acli command to acli-help.txt.
# Rerun after an acli upgrade and read `git diff` to see what changed.
set -euo pipefail
cd "$(dirname "$0")"

subcommands() {
  acli "$@" --help 2>&1 | awk '/^(Available|Additional) Commands/ {f=1; next} /^[^ ]/ {f=0} f && NF {print $1}'
}

walk() {
  printf '\n===== acli %s\n\n' "$*"
  acli "$@" --help 2>&1
  local sub
  for sub in $(subcommands "$@"); do
    case "$sub" in help | rovodev) ;; *) walk "$@" "$sub" ;; esac
  done
}

{
  acli --version | head -1
  walk
  # Not reached by the walk: `guard auth` is hidden from listings, `rovodev --help` needs a login.
  walk guard auth
  walk rovodev auth
} > acli-help.txt
