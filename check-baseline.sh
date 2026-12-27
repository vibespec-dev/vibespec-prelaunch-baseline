#!/usr/bin/env bash
# check-baseline.sh — print candidate locations for a human to review.
# Read-only and local. Uses grep, find, and git. Makes no network requests.
# It does not score the project and does not decide whether a match is a problem.
#
# Usage: ./check-baseline.sh [project-directory]
# Default directory: the current directory.

set -u

ROOT="${1:-.}"
if [ ! -d "$ROOT" ]; then
  echo "Not a directory: $ROOT" >&2
  exit 2
fi
cd "$ROOT" || exit 2

# Skip dependency folders and these baseline helper files if copied into the repo.
# Build output stays in scope for Section 1 so bundled secrets can show up,
# and is excluded in Section 4 to avoid minified bundle noise.
SKIP=(--exclude-dir=node_modules --exclude-dir=.git --exclude-dir=vendor --exclude=check-baseline.sh --exclude=PRELAUNCH-BASELINE.md --exclude=AGENTS.md --exclude=README.md)
SKIP_BUILD=(--exclude-dir=.next --exclude-dir=dist --exclude-dir=build --exclude-dir=out)

section() {
  printf '\n== %s ==\n' "$1"
}

echo "VibeSpec pre-launch baseline: candidate lines for you to review."
echo "Directory: $(pwd)"
echo "This script lists places to look. It does not decide whether a match is a problem."

section "1. Possible secrets in source or build output"
grep -RInE 'service_role|sk_live_|whsec_|NEXT_PUBLIC_[A-Za-z0-9_]*(SERVICE_ROLE|SECRET|PRIVATE)|VITE_[A-Za-z0-9_]*(SERVICE_ROLE|SECRET|PRIVATE)' . "${SKIP[@]}" 2>/dev/null || echo "(no matches)"

section "1b. Env files tracked by git"
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  tracked="$(git ls-files | grep -E '(^|/)\.env' || true)"
  if [ -n "$tracked" ]; then
    printf '%s\n' "$tracked"
    echo "Review each tracked env file. Only an example file with sample values should be tracked."
  else
    echo "(no tracked .env files)"
  fi
else
  echo "(not a git repository; skipped tracked .env check)"
fi

section "2. Rate limits (check these yourself)"
echo "Text search cannot confirm a rate limit. Check login, password reset, OTP, email, and AI endpoints yourself."
echo "Confirm the limit is enforced on the server or by the auth provider, not only in the browser."
echo "Confirm failed attempts are capped per account or identifier, not only per IP address."

section "3. Route files whose path mentions setup, admin, seed, migration, debug, test, or internal"
find . \( -path ./node_modules -o -path ./.git -o -path ./vendor -o -path '*/node_modules' -o -path '*/.git' \) -prune -o -type f -print 2>/dev/null \
  | grep -Ei '(^|/)(app|pages|routes|api|functions|server)/' \
  | grep -Ei 'setup|admin|seed|migrat|debug|test|internal' \
  | grep -Ev '\.(test|spec)\.[cm]?[jt]sx?$' \
  || echo "(no matches)"

section "4. catch blocks and env fallbacks to read for fail-open behavior"
grep -RInE 'catch[[:space:]]*\{|catch[[:space:]]*\([^)]*\)[[:space:]]*\{|\.catch\(|process\.env\.[A-Za-z0-9_]+[[:space:]]*(\|\||\?\?)' . "${SKIP[@]}" "${SKIP_BUILD[@]}" 2>/dev/null || echo "(no matches)"

printf '\nReview these matches yourself. A listed line is a place to look, not a verdict.\n'
exit 0
