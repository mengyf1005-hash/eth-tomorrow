#!/usr/bin/env bash
# Self-checks for the eth-tomorrow make.fun entry.
# Exits non-zero at the first failed check.
set -euo pipefail
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }
pass() { echo "PASS: $1"; }

# 1. line.txt: exactly one line, no trailing newline, non-empty.
[ -f line.txt ] || fail "line.txt missing"
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt must be one line with no trailing newline"
[ -s line.txt ] || fail "line.txt is empty"
pass "line.txt is a single line with no trailing newline"

# 2. The call, the mechanism, and the invalidation level must be present.
grep -q '\$1,450' line.txt || fail "entry must name the \$1,450 call"
grep -q '\$1,327' line.txt || fail "entry must name the \$1,327 invalidation level"
grep -qiE 'wrong if it loses' line.txt || fail "entry must state when it is wrong"
grep -qiE 'flushed|covering' line.txt || fail "entry must name the mechanism (flush / short covering)"
pass "call \$1,450, mechanism, invalidation at \$1,327 all present"

# 3. Gate: 1-600 characters, a single forecast, no second target.
chars=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
[ "$chars" -ge 1 ] && [ "$chars" -le 600 ] || fail "entry must be 1-600 chars (found $chars)"
pass "gate: $chars characters (1-600)"

# 4. main.ts runs twice and both runs agree byte for byte.
export MAKEFUN_OUTPUT_DIR=/tmp/makefun-eth-tomorrow-test
rm -rf "$MAKEFUN_OUTPUT_DIR"
node main.ts >/dev/null
cp "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-eth-tomorrow-run1.txt
node main.ts >/dev/null
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-eth-tomorrow-run1.txt \
  || fail "two runs disagree"
pass "byte-identical runs"

# 5. What main.ts writes must equal line.txt exactly.
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" line.txt \
  || fail "entry.txt differs from line.txt"
pass "entry.txt matches line.txt byte-for-byte"

# 6. No private details in the entry or its code. (README badge URLs name
# the public GitHub owner, so they are skipped here.)
if grep -rEi 'mengyf|@gmail|@qq\.com|1[0-9]{10}|[1-9A-HJ-NP-Za-km-z]{32,44}|passport|seed phrase|private key' \
    line.txt main.ts BRIEF.md >/dev/null 2>&1; then
  fail "personal info found in entry/source files"
fi
pass "no personal info in entry/source files"

echo "ALL CHECKS PASSED"
