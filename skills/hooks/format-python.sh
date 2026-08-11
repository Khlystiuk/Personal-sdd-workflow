#!/bin/sh
# Cursor afterFileEdit hook: formats and lints edited Python files with ruff.
#
# Receives the hook payload as JSON on stdin; `file_path` is an absolute path.
# Cursor reads no output from afterFileEdit, so this hook cannot report
# success or failure to the agent. Verifying formatting is therefore part of
# the code-gen skill, which runs `ruff format --check .` and `ruff check .`
# explicitly before reporting a step done.
#
# Requires ruff on PATH. Exits 0 without acting when ruff is absent, so a
# missing formatter never blocks an edit.

command -v ruff >/dev/null 2>&1 || exit 0

payload=$(cat)
file_path=$(
  printf '%s' "$payload" |
  python3 -c 'import json,sys; print(json.load(sys.stdin).get("file_path",""))' 2>/dev/null
) || exit 0

case "$file_path" in
  *.py)
    [ -f "$file_path" ] || exit 0
    ruff format -- "$file_path"
    ruff check --fix -- "$file_path"
    ;;
esac

exit 0
