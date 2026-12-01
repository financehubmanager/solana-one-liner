# TEST REPORT — The Solana One-Liner Open

- **Bounty:** The Solana One-Liner Open (`u-hamsyh-the-solana-one-liner-open-d06f1b73`)
- **Account:** make.fun @budi-hertanto
- **Repo lokal:** `~/workspace/makefun/solana-one-liner/` (commit lokal `4d1f7db`, belum di-push)
- **Tester:** independen (bukan builder). BUILD_REPORT.md dibaca dulu, lalu SEMUA klaim diverifikasi ulang dari kode dan output — bukan dipercaya begitu saja.
- **Waktu test:** 2026-12-01 ~19:55–20:05 WIB (cutoff submit 21:40 WIB)
- **Verdict: LAYAK SUBMIT** — tidak ditemukan cacat fatal maupun non-fatal.

## Baris terpilih

> Send money home on Solana and it lands before your text saying 'sent' does — about half a second, for less than a cent.

## 1. main.py — kode

Dibaca langsung (`main.py`, 1672 byte). Terverifikasi:

- **Stdlib saja:** satu-satunya import adalah `import os`. Tidak ada `time`, `random`, `socket`, `urllib`, `requests`, `environ` (grep dikonfirmasi — satu-satunya kemunculan kata "network/clock/random" hanya di docstring).
- **Deterministik:** konstanta string tetap; tanpa network, clock, random, atau input environment.
- **Tulis langsung:** `open(OUTPUT_PATH, "w", encoding="utf-8")` ke `/output/entry.txt` — bukan `tempfile.mkstemp` / `os.replace`.
- **`os.makedirs("/output", exist_ok=True)`** ada; **`os.chmod(OUTPUT_PATH, 0o644)`** sesudah tulis.
- Docstring mencantumkan sha256 dan angka yang sama dengan yang terukur (lihat poin 2) — konsisten, bukan klaim kosong.

## 2. Output — 2x run, angka diukur sendiri

Dijalankan 2x berturut-turut (`python3 main.py`), output disalin ke `/tmp/run1.txt` dan `/tmp/run2.txt`:

| Ukuran | Klaim builder | Terukur tester | Cocok |
|---|---|---|---|
| Karakter | 119 | **119** | ya |
| Byte UTF-8 | 121 | **121** | ya |
| sha256 | `3aee5c49ffbf246d99e309815fbc899eb90fda91032c2a8c1aa6af60860476f2` | **`3aee5c49ffbf246d99e309815fbc899eb90fda91032c2a8c1aa6af60860476f2`** | ya |
| Mode file | 0644 | **644** (`stat`) | ya |
| Trailing newline | tidak ada | **tidak ada** | ya |
| Byte-identik 2 run | ya | **`cmp` identik** | ya |

Gate sealed scorer: UTF-8 ✓, 1–200 karakter (119) ✓, bukan hanya whitespace ✓. Em dash adalah U+2014 (3 byte UTF-8) — menjelaskan selisih 121 − 119 = 2 byte.

## 3. Isi repo

- **LICENSE:** MIT, `Copyright (c) 2026 Budi Hertanto` ✓ (baris 1–3 dibaca langsung).
- **README.md:** memuat **3 badge make.fun** — badge bounty, badge rank, badge reward — semuanya untuk slug `u-hamsyh-the-solana-one-liner-open-d06f1b73` dan repo `financehubmanager/solana-one-liner` ✓. README juga memuat baris, angka 119 karakter, dan sha256 yang sama dengan yang terukur.
- **`.makefun/owner.json`:** `{"wallet":"5XrS76uzjrhf9pyMBVQpfL1SpyxX7Dk8vyFUncED2o39"}` ✓.
- **Git (hanya di direktori repo ini):** `git log` → `4d1f7db Solana One-Liner Open entry: remittance line, sim-judge 4-0` (Budi Hertanto, 2026-12-01 12:53 UTC); `git status` → working tree clean sebelum TEST_REPORT ini ditulis. Repo **belum di-push** (push menjadi urusan pipeline/koordinator).

## 4. Kritik kualitas baris vs brief juri (5 kriteria berurut)

1. **Pitch nyata yang dilakukan network dengan baik:** ✓ "Send money home ... lands ... about half a second, for less than a cent" — pengiriman uang cepat + murah adalah hal nyata yang dilakukan Solana dengan baik, bukan slogan generik.
2. **Spesifik + sedikit mengejutkan:** ✓ Adegan konkret (uang sampai sebelum teks "sent" si pengirim sendiri terbaca) + angka ("about half a second", "less than a cent"). Tidak bisa dipakai untuk chain mana pun tanpa kehilangan makna.
3. **Sedikit kata, ritme mudah diulang:** ✓ 119 karakter, satu kalimat, ritme percakapan yang bisa diulang ke teman.
4. **Network, bukan koin/harga/return:** ✓ Tidak menyebut SOL, harga koin, atau return. "Less than a cent" adalah **biaya transaksi**, bukan harga koin — tidak melanggar kriteria 4.
5. **Bersih bagi orang luar crypto:** ✓ Tidak ada jargon (tanpa "blockchain", "finality", "TPS", "wallet", "gas", "on-chain"). "Solana" adalah nama network yang sedang di-pitch; "send money home", "text", "half a second", "less than a cent" semuanya bahasa polos.

**Akurasi angka:** "~setengah detik, kurang dari satu sen" akurat sebagai klaim tentang Solana tanpa overclaim — block time Solana ~400 ms dan fee tipikal di bawah satu sen; kata "about" memberi hedge yang jujur. Tidak ada klaim "instant", "free", atau "fastest".

**Cacat (typo / tanda baca / kejelasan):** tidak ditemukan. Ejaan bersih; tanda baca benar (em dash U+2014, kutip tunggal di 'sent', titik akhir); konstruksi "before your text saying 'sent' does" eliptis tapi gramatikal dan natural ("does" = "lands"). Tidak ada cacat konkret untuk didaftarkan.

## 5. Duel independen (sim-judge teks, 1 duel)

- **Lawan:** baris generik lemah — "Solana is fast, cheap and secure — the future of money, built for everyone."
- **Percobaan 1 (Gemini, default):** GAGAL — `RuntimeError: Gemini HTTP 429 (no retry left)`. Sesuai instruksi, fallback ke DeepSeek.
- **Percobaan 2 (`--provider deepseek`):** selesai. Hasil (field JSON, bukan kalimat alasan):
  - call1: **A +5 (k1)**, call2: **A +4 (k1)** → **A menang, margin rata-rata +4.5**, kriteria penentu **k1** di kedua panggilan.
- Baris terpilih menang **jelas** atas baris generik, sesuai syarat. Margin +4.5 mendekati maksimum skala 1–5. Catatan: duel ini via DeepSeek (opini kedua / cadangan) karena Gemini 429; hasil searah dengan round-robin builder (A 4–0, semua menang di k1/k2).

## PENDING (bukan gagal)

- **Kit check via `node cli/makefun.mjs` ditahan koordinator** menunggu go-ahead user — tidak dijalankan tester (larangan keamanan: direktori kit tidak dibuka/dijalankan/disalin). Status ini dicatat sebagai PENDING, bukan gagal.
- Repo lokal belum di-push; push + bundle + submit menjadi urusan pipeline/koordinator.

## Verdict

**LAYAK SUBMIT.** Semua klaim builder terverifikasi ulang dari kode dan output (119 karakter / 121 byte / sha256 cocok persis, 2 run byte-identik, mode 0644). Baris bersih terhadap kelima kriteria brief juri, angka akurat tanpa overclaim, tanpa typo/tanda baca/cacat kejelasan, dan menang telak +4.5 atas baris generik di duel independen. Tidak ada perubahan pada `main.py` (tidak ada cacat fatal yang perlu diperbaiki).
