# The Solana One-Liner Open

[![make.fun · u-hamsyh-the-solana-one-liner-open-d06f1b73](https://make.fun/badge/u-hamsyh-the-solana-one-liner-open-d06f1b73.svg)](https://make.fun/bounty/u-hamsyh-the-solana-one-liner-open-d06f1b73?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-the-solana-one-liner-open-d06f1b73)
[![rank](https://make.fun/badge/u-hamsyh-the-solana-one-liner-open-d06f1b73/financehubmanager/solana-one-liner/rank.svg)](https://make.fun/bounty/u-hamsyh-the-solana-one-liner-open-d06f1b73/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-the-solana-one-liner-open-d06f1b73)
[![reward](https://make.fun/badge/u-hamsyh-the-solana-one-liner-open-d06f1b73/financehubmanager/solana-one-liner/reward.svg)](https://make.fun/bounty/u-hamsyh-the-solana-one-liner-open-d06f1b73?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-the-solana-one-liner-open-d06f1b73)

Entry for the make.fun bounty **"The Solana One-Liner Open"** — one line,
at most 200 characters: a one-line pitch for Solana that names something
real the network does well.

## The line

> Send money home on Solana and it lands before your text saying 'sent' does — about half a second, for less than a cent.

119 characters. Chosen by a round-robin duel (sim-judge, DeepSeek proxy)
over 5 finalists drawn from 10 drafted candidates across 4 patterns:
undefeated 4–0, including wins over the "400 milliseconds" line (+2.0),
the coffee line (+2.5), the text-message comparison (+3.0), and the
"fast enough to be boring" twist (+2.5) — all decided on criterion #1,
because only this line pairs a real Solana fact (money in ~half a
second, for less than a cent) with one concrete, repeatable scene.

## How it runs

`main.py` (Python stdlib only) writes the fixed line deterministically to
`/output/entry.txt` — no network, no clock, no randomness, no environment
input. Same bytes on every run (sha256
`3aee5c49ffbf246d99e309815fbc899eb90fda91032c2a8c1aa6af60860476f2`).

```sh
python3 main.py
cat /output/entry.txt
```

## Files

- `main.py` — the entrypoint
- `LICENSE` — MIT
- `.makefun/owner.json` — wallet claim file for the make.fun account
- `BUILD_REPORT.md` — candidate table, duel results, verification
