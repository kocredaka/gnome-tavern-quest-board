# DEMO-SCRIPT — The Gnome Tavern Quest Board (3 menit)

Naskah untuk video demo 3 menit (user yang rekam). Semua langkah sudah
teruji di devnet lokal; di testnet langkahnya identik, hanya chain-id dan
alamat RPC yang berbeda. Tampilkan gnoweb (board) + terminal berdampingan.

## 0:00–0:20 — Hook (board)

- Buka board gnoweb:
  `http://127.0.0.1:8888/r/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/questboard`
  (testnet: `https://latest.testnets.gno.land/r/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/questboard`)
- Narasi: "Ini papan quest on-chain. Poster mengunci hadiah di escrow,
  adventurer mengerjakan, Tavern Keeper menengahi sengketa — semua di Gno,
  tanpa frontend terpisah, halamannya dirender langsung dari realm."

## 0:20–1:00 — Buat quest (poster)

- Terminal (kunci poster):
  `CreateQuest "Slay the cave rats" "Clear the cellar." <arbiter> 24 -send 5000ugnot`
- Refresh board: quest #0 muncul, status **Open**, escrow locked 5000 ugnot.
- Narasi: "Hadiah 5000 ugnot langsung terkunci di escrow realm saat quest dibuat."

## 1:00–1:40 — Claim + bukti (adventurer)

- Terminal (kunci adventurer): `ClaimQuest 0`, lalu
  `SubmitProof 0 "https://example.com/proof-rats"`.
- Refresh board: status **Submitted**, buka detail quest — bukti tampil.
- Narasi: "Satu quest, satu pengambil. Bukti tercatat on-chain."

## 1:40–2:20 — Konfirmasi, escrow cair

- Terminal (poster): `ConfirmComplete 0`.
- Tunjukkan saldo adventurer naik 5000 ugnot + board status **Resolved**,
  escrow locked kembali 0.
- Narasi: "Poster konfirmasi, escrow langsung cair ke adventurer. Tanpa perantara."

## 2:20–2:50 — Sengketa (Tavern Keeper)

- Buat quest kedua, claim, submit, lalu poster `OpenDispute`.
- Tunjukkan percobaan resolve dengan kunci yang salah DITOLAK chain,
  lalu arbiter (`ResolveDispute <id> true`) menyelesaikan dan dana cair.
- Narasi: "Kalau berselisih, Keeper yang ditunjuk saat quest dibuat yang
  memutuskan — dan hanya dia yang bisa."

## 2:50–3:00 — Penutup

- Tampilkan `gno test ./...` — 18/18 hijau.
- Narasi: "Quest Board: escrow, timeout, arbiter, dan UI gnoweb — satu realm,
  satu package, semua teruji. Kode publik, live di testnet Gno.land."

## Catatan rekaman

- Siapkan 2 kunci (poster + adventurer) + 1 arbiter sebelum rekam;
  di devnet ketiganya sudah pre-funded (lihat `SETUP-PROOF.md` §4).
- Timeout 1 jam tidak didemokan live (butuh block time) — sebutkan saja:
  "kalau poster diam lewat deadline, adventurer bisa klaim sendiri
  lewat ClaimTimeout — teruji di test suite."
- Durasi tiap segmen longgar ±10 detik; total target 3:00.
