# ETH Tomorrow: Sharpest Price Call Wins $3 — make.fun entry

[![make.fun · u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0](https://make.fun/badge/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0.svg)](https://make.fun/bounty/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0)
[![rank](https://make.fun/badge/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0/mengyf1005-hash/eth-tomorrow/rank.svg)](https://make.fun/bounty/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0)
[![reward](https://make.fun/badge/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0/mengyf1005-hash/eth-tomorrow/reward.svg)](https://make.fun/bounty/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0)

A one-line ETH forecast for competition
`u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0`
($3 pot, 3 paid places, free entry, deadline 2026-12-06T16:40:00Z).

## Entry

> ETH grinds toward $1,450 tomorrow: the $1,243 capitulation wick already flushed leveraged longs, shorts are covering into the bounce, and thin weekend flows favour a slow drift higher; wrong if it loses $1,327, today's low.

The call: **$1,450** for ETH tomorrow (Dec 7). The reasoning: the
$1,243 capitulation wick already flushed leveraged longs, shorts are
covering into the bounce, and thin weekend flows favour a slow drift
higher. Wrong if ETH loses **$1,327**, today's low — well inside the
600-character gate. `BRIEF.md` holds the full price-source record
behind the call.

## Build / run

Needs Node 22+ (only `node:fs`, `node:path`, `node:url`).

```sh
# writes line.txt byte-identically to $MAKEFUN_OUTPUT_DIR/entry.txt
# (default /output/entry.txt)
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts

# run the checks
./test.sh
```

`main.ts` is deterministic: the same input bytes always give the same
output bytes — no network, no timestamps in the output.

## Files

| File | Purpose |
| --- | --- |
| `line.txt` | The entry — one line, no trailing newline |
| `main.ts` | Deterministic writer to `entry.txt` |
| `test.sh` | Entry checks (call, thesis, invalidation, determinism, no personal info) |
| `BRIEF.md` | Competition brief, price sources, reasoning |
| `LICENSE` | MIT |

## Status

Built 2026-12-06. **NOT submitted.**
