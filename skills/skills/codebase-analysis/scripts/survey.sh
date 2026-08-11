#!/bin/sh
# Mechanical repo inventory for the codebase-analysis skill. Prints size,
# languages, dependency/build files, and likely entry points in one call
# instead of a dozen separate tool calls.
#
# Usage: sh .cursor/skills/codebase-analysis/scripts/survey.sh [root]
# Reads only file names and sizes, never file contents.

root="${1:-.}"
cd "$root" || exit 1

# Directories that inflate every count without teaching anything.
PRUNE='-name .git -o -name node_modules -o -name .venv -o -name venv
       -o -name __pycache__ -o -name .mypy_cache -o -name .pytest_cache
       -o -name .ruff_cache -o -name dist -o -name build -o -name .tox
       -o -name site-packages -o -name .next -o -name target'

files() {
  # shellcheck disable=SC2086
  find . \( $PRUNE \) -prune -o -type f -print
}

echo "== ROOT"
pwd

echo
echo "== SIZE"
printf 'tracked-ish files: %s\n' "$(files | wc -l | tr -d ' ')"
if [ -d .git ] && command -v git >/dev/null 2>&1; then
  printf 'git files: %s\n' "$(git ls-files 2>/dev/null | wc -l | tr -d ' ')"
  printf 'branch: %s\n' "$(git rev-parse --abbrev-ref HEAD 2>/dev/null)"
  printf 'head: %s\n' "$(git log -1 --format='%h %ad %s' --date=short 2>/dev/null)"
else
  echo "git: not a repository"
fi

echo
echo "== LANGUAGES (by file count)"
files | sed -n 's/.*\.\([A-Za-z0-9_]*\)$/\1/p' | sort | uniq -c | sort -rn | head -15

echo
echo "== TOP-LEVEL LAYOUT"
find . -maxdepth 1 -mindepth 1 \( $PRUNE \) -prune -o -print | sed 's|^\./||' | sort

echo
echo "== DEPENDENCY / BUILD / CONFIG FILES"
for f in pyproject.toml setup.py setup.cfg requirements.txt requirements-dev.txt \
         Pipfile poetry.lock uv.lock environment.yml tox.ini pytest.ini \
         package.json Makefile justfile Dockerfile docker-compose.yml \
         compose.yaml .pre-commit-config.yaml .ruff.toml ruff.toml \
         .env.example .cursorignore .gitignore; do
  [ -f "$f" ] && printf '%s\n' "$f"
done
find . -maxdepth 3 \( $PRUNE \) -prune -o -path './.github/workflows/*' -print 2>/dev/null | sed 's|^\./||'

echo
echo "== READMES AND DOCS"
files | grep -Ei '(readme|changelog|contributing|architecture)' | sed 's|^\./||' | head -20
[ -f docs/skills-helpers/INDEX.md ] && echo "docs/skills-helpers/INDEX.md  <- read this first"
[ -f docs/skills-helpers/FEATURES.md ] && echo "docs/skills-helpers/FEATURES.md"

echo
echo "== LIKELY ENTRY POINTS"
{
  files | grep -E '/(main|app|cli|__main__|manage|server|wsgi|asgi|run)\.py$'
  files | grep '\.py$' > /tmp/.survey_py 2>/dev/null
  [ -s /tmp/.survey_py ] && xargs grep -l 'if __name__ == .__main__.' < /tmp/.survey_py 2>/dev/null
} | sed 's|^\./||' | sort -u | head -20
[ -f pyproject.toml ] && grep -n -A5 '\[project.scripts\]' pyproject.toml 2>/dev/null

echo
echo "== TESTS"
files | grep -E '(^\./tests?/|test_.*\.py$|.*_test\.py$)' | sed 's|^\./||' > /tmp/.survey_tests
printf 'test files: %s\n' "$(wc -l < /tmp/.survey_tests | tr -d ' ')"
head -10 /tmp/.survey_tests

echo
echo "== LARGEST SOURCE FILES (lines)"
files | grep -E '\.(py|js|ts|tsx|jsx|go|rs|java|rb|sh)$' > /tmp/.survey_src
if [ -s /tmp/.survey_src ]; then
  xargs wc -l < /tmp/.survey_src 2>/dev/null \
    | grep -v ' total$' | sort -rn | head -15
fi
rm -f /tmp/.survey_py /tmp/.survey_tests /tmp/.survey_src

echo
echo "== END OF SURVEY"
