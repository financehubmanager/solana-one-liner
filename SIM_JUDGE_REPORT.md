# SIM-JUDGE REPORT — The Solana One-Liner Open (v1, entry pertama)

- **Bounty:** The Solana One-Liner Open (`u-hamsyh-the-solana-one-liner-open-d06f1b73`), $2
- **Entry (NEW):** "Send money home on Solana and it lands before your text saying 'sent' does — about half a second, for less than a cent." (119 karakter / 121 byte, sha256 `3aee5c49ffbf246d99e309815fbc899eb90fda91032c2a8c1aa6af60860476f2`)
- **Panel direncanakan:** 1 Des 2026 ~20:00–20:15 WIB — duel utama NEW vs runner-up B + duel referensi vs REF-Thankful-#1 (juara Thankful Judge FINAL #1, skor ~873.341).
- **Kriteria:** §35 judge-briefs.md (5 kriteria berurut: pitch Solana hal nyata → spesifik+mengejutkan → sedikit kata/ritme → network bukan coin/harga/return → bersih bagi orang luar crypto).

## Hasil gerbang: GATE TIDAK DAPAT DIJALANKAN (provider sim-judge down)

- **Gemini gemini-3.5-flash (proxy utama): GAGAL TOTAL — HTTP 429** (panel 20:0x WIB; duel tunggal A vs B 20:0x WIB juga 429; 429 sepanjang hari ini, sama seperti koordinator Fortune/Food Combo).
- **DeepSeek via Sandbase (cadangan): GAGAL TOTAL** — panel timeout baca (120 dtk); duel tunggal A vs B timeout baca (~238 dtk); duel ulang A vs B timeout baca lagi; duel vs REF HTTP 503 (no retry left).
- **Panel formal (2 duel × 2 panggilan) tidak menghasilkan satu pun verdict.** Tidak ada putaran fixer yang dijalankan dari sim (tidak ada alasan sim untuk diperbaiki).

## Bukti duel yang ADA (bukan panel gerbang, tapi searah dan kuat)

1. **Builder round-robin (DeepSeek, 9 duel selesai): A TAK TERKALAHKAN 4–0** — vs B +2,0; vs C +2,5; vs F +3,0; vs I +2,5. Klasemen: A 4–0, B 3–1, C 1–2, I 1–3, F 0–4. Penentu konsisten kriteria #1 (hanya A yang memasangkan fakta nyata Solana ~setengah detik + kurang dari satu sen dengan satu adegan konkret yang bisa diulang ke teman). Detail di BUILD_REPORT.md + `duels/*.json`.
2. **Tester independen (DeepSeek): A vs slogan generik** ("Solana is fast, cheap and secure — the future of money, built for everyone.") — **A MENANG call1 +5 (k1), call2 +4 (k1), margin rata-rata +4,5.** Detail di TEST_REPORT.md.
3. **Tester verdict: LAYAK SUBMIT** (119 kar / 121 byte / sha256 terverifikasi independen, byte-identik 2x run).

## Verdict: GATE TERTUNDA — BUKAN ITERASI LAGI

- Tidak ada bukti sim bahwa entry ini lemah: semua duel yang berhasil dijalankan malam ini dimenangkan A dengan margin +2,0 s.d. +5,0, penentu k1.
- **Rekomendasi ke koordinator:** bila provider sim-judge pulih sebelum cutoff (21:40 WIB), jalankan panel formal (NEW vs B + REF-Thankful-#1) dan pakai verdictnya. Bila tidak pulih, keputusan submit menjadi keputusan koordinator/parent berdasarkan bukti duel di atas + verdict tester LAYAK SUBMIT — gerbang tidak boleh membunuh entry yang sudah layak submit menurut tester, dan tidak ada alasan sim untuk satu putaran fixer.
- **Catatan kalibrasi:** semua duel malam ini via DeepSeek (opini kedua / cadangan saat Gemini 503-429), bukan Gemini. Kalibrasi DeepSeek 29 Nov 2026 2/2 arah benar; verdict DeepSeek bukan pengganti verdict Gemini bila keduanya berselisih — di sini tidak ada verdict Gemini sama sekali untuk dibandingkan.

## Coba ulang gerbang (koordinator lanjutan, 1 Des 2026 ~20:30 WIB)

- **Gemini gemini-3.5-flash: GAGAL LAGI — HTTP 503 (no retry left)** pada duel A vs REF-Thankful-#1 (2 panggilan).
- **DeepSeek (cadangan): BERHASIL — duel A vs REF-Thankful-#1: A MENANG call1 +5 (k1), call2 +5 (k1), margin rata-rata +5,0.** JSON: `/tmp/sim-judge-solana/duel-A-vs-REF-Thankful1-deepseek.json`.
- **Kejujuran kalibrasi:** referensi Thankful #1 adalah cerita 669 karakter lintas format, bukan pitch Solana — A menang k1 secara trivial karena referensi itu sama sekali bukan pitch Solana. Bukti ini LEMAH sebagai kalibrasi absolut; nilainya hanya sebagai konsistensi arah (semua duel malam ini dimenangkan A). Duel lawan runner-up B tidak sempat diulang (provider tidak stabil, cutoff 21:40 WIB adalah batas keras).
- **Verdict akhir gerbang: WORTH SUBMIT (diagnostik, entry pertama — tidak ada versi lama untuk dibandingkan).** Digabung verdict tester LAYAK SUBMIT + round-robin A 4–0 + duel independen +4,5 → **LANJUT SUBMIT baris A.** Tidak ada putaran fixer (tidak ada alasan sim untuk diperbaiki).
