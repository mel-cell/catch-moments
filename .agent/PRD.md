# PRD: Berburu Jejak Dunia Nyata

## 1. Overview
Game eksplorasi solo berbasis persepsi visual. Player mendapat misi harian berupa clue abstrak, lalu memotret/mencatat interpretasi mereka dari dunia nyata. Semua offline, tanpa GPS, tanpa marker peta.

## 2. Target Platform
- **Mobile (Android)** — Flutter, offline-first

## 3. Core Mechanic
- **Daily Signal** — setiap hari 1-3 clue baru (random dari pool)
- **Interpretasi** — player foto/gambar/catat sesuatu yang menurut mereka cocok
- **Resonance Score** — skor berdasarkan: relevansi interpretasi, kreativitas, keunikan
- **Jurnal** — koleksi pribadi momen yang terkumpul

## 4. Fitur MVP
| Fitur | Detail |
|-------|--------|
| Daily Signal | Clue harian dari pool ~100 clue |
| Kamera Capture | Ambil foto langsung dari app |
| Journal | Galeri kronologis semua submission |
| Scoring | Auto score (harian) + manual self-rating (optional) |
| Streak | Bonus poin untuk submit berturut-turut |
| Stats | Total momen, streak, resonance points |

## 5. Clue Categories (contoh)
- **Warna** — "Cari warna yang sama dengan langit senja"
- **Bentuk** — "Bayangan yang mirip hewan"
- **Tekstur** — "Permukaan yang terasa seperti kulit naga"
- **Kontras** — "Sesuatu yang menonjol di tempat yang biasa"
- **Emosi** — "Tempat yang bikin kamu merasa tenang"

## 6. Tech Stack
- Flutter + Dart
- `camera` — akses kamera
- `hive` / `sqflite` — local DB
- `path_provider` — file storage
- `permission_handler` — izin kamera
- No backend, no network required

## 7. Phase 2 (after MVP)
- Leaderboard (local)
- Daily reminder notif
- Export journal ke PDF
- AI-assisted relevance check (TensorFlow Lite)
