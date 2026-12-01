#!/usr/bin/env bash
# Round-robin duel for solana-one-liner finalists A, B, C, F, I.
# Each duel = 2 calls (both orders) inside sim-judge.py.
set -u
cd ~/workspace/makefun/sim-judge || exit 1
OUT=~/workspace/makefun/solana-one-liner/duels
mkdir -p "$OUT"
SLUG="u-hamsyh-the-solana-one-liner-open-d06f1b73"

declare -A T
T[A]="Send money home on Solana and it lands before your text saying 'sent' does — about half a second, for less than a cent."
T[B]="Solana moves money in about 400 milliseconds for less than a penny — faster than your bank's 'processing' screen can even load."
T[C]="On Solana, paying for coffee costs less than the napkin it comes with — and the money arrives before the barista finishes pouring."
T[F]="Solana sends money as fast as a text message — and the fee is smaller than the dot at the end of this sentence."
T[I]="Thousands of payments a second, each cheaper than a cent — Solana is the first network fast enough to be boring, and that's the point."

for pair in "A C" "A F" "A I" "B C" "B F" "B I" "C F" "C I" "F I"; do
  set -- $pair
  x=$1; y=$2
  echo "=== DUEL $x vs $y ==="
  python3 sim-judge.py --provider deepseek duel --slug "$SLUG" --text-a "${T[$x]}" --text-b "${T[$y]}" --out "$OUT/duel-${x}vs${y}.json" 2>&1 | tail -5
  echo
done
echo "ALL DUELS DONE"
