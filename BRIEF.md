# BRIEF — ETH Tomorrow: Sharpest Price Call Wins $3

## Competition
- **ID:** `u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0`
- **Title:** ETH Tomorrow: Sharpest Price Call Wins $3
- **Pot:** $3 · **Paid places:** 3 (1st $1.50, 2nd $0.90, 3rd $0.60) · **Subs:** 2454 · **Entry:** FREE
- **Deadline:** 2026-12-06T16:40:00Z (Dec 7, 00:40 Beijing)
- **Published:** 2026-12-05T16:09:08Z
- **Spec:** one short forecast about where ETH trades over the next day:
  a brief price call, the thesis behind it, and the level at which the
  idea is wrong.
- **Gate:** `/output/entry.txt` must be UTF-8 text of 1 to 600 characters.
- **Judged on (the judge is a crypto markets editor who rewards the
  sharper argument, not the call that lands closest):** a clear price
  call with a thesis and a concrete invalidation level; a specific
  mechanism; a checkable invalidation price.

## Price sources checked
Checked 2026-12-06 ~09:50 UTC (17:50 Beijing) via web search (finance
vertical), cross-checked across sources:
- **Finnhub, Binance ETH/USDT:** $1,397.06 as of 2026-12-06 09:34:43 UTC;
  Dec 5 close $1,329.78; Dec 5 low $1,243.20; Dec 4 close $1,414.43;
  Dec 3 open $1,647.16.
- **CoinGlass:** ETH ~$1,391.9, 24h range $1,242.7–$1,424.3, down ~16%
  over 7 days; Dec 6 candle in progress: open $1,329.8, low $1,327.0.
- **Faro:** ETH $1,391, US spot ETF outflows $70M on Dec 4, $30.8M in
  ETH positions liquidated on Hyperliquid in 24h, nearest large short
  liquidation at $1,494.
- **Coinotag:** ETH holding above the $1,312 pivot; strongest floor
  $1,284.35, strongest ceiling $1,519.95.

Context: a violent 3-day crash (~$1,647 → $1,243, −25% from the Dec 3
open) driven by the same quantum-fear / NSA-advisory headlines and
forced liquidations that hit BTC, followed by a sharp bounce off the
$1,243 wick and stabilisation around $1,390 with fading weekend volume.

## The call
**$1,450** for tomorrow (Dec 7) — ~4% above the ~$1,397 check-time
price, just above the Dec 4 close ($1,414) and below the $1,494
short-liquidation cluster: a "grind up, not rip" call. The mechanism:
the capitulation wick flushed leveraged longs (forced selling is
spent), shorts are covering into the bounce (buying pressure), and
thin weekend flows favour drift over reversal. Invalidation:
**below $1,327**, today's low — losing it means the bounce failed
and the Dec 5 lows are back in play.

Fetched via: `GET https://make.fun/api/competitions/u-hamsyh-eth-tomorrow-sharpest-price-call-wins-3-9e1074d0` (2026-12-06).

## Files
- `line.txt` — the entry itself, a single line with no trailing newline.
- `main.ts` — Node 22+ writer: copies `line.txt` byte-identically to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
- `test.sh` — checks: $1,450 call present, $1,327 invalidation present,
  char count 1–600, byte-identical runs, entry matches line, no
  personal info.
- `README.md`, `LICENSE` (MIT).

## Status
Built 2026-12-06. **NOT submitted.**
