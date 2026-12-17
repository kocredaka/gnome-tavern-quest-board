# STATUS — The Gnome Tavern Quest Board

Update: 28 Nov 2026 ~22:45 WIB. Deadline submit: **18 Des 2026 08:00 WIB**.

## Ringkasan: BUILD + DEPLOY TESTNET SELESAI — TINGGAL GITHUB PUSH + VIDEO

| Item | Status |
|---|---|
| Verifikasi DoraHacks | ✅ SELESAI — URL resmi + 16 slot hadiah terverifikasi (lihat RESEARCH.md) |
| Toolchain Gno v1.8.0 | ✅ SELESAI — Go 1.23.4 + gno/gnokey/gnodev, GNOROOT diarahkan ke ~/gno-src |
| Tutorial counter | ✅ SELESAI — `gno test` hijau |
| Realm + package + Render | ✅ SELESAI — `r/questboard` + `p/tavern/v0` |
| Test suite | ✅ SELESAI — **18/18 HIJAU** (`gno test ./...`) |
| E2E devnet (2 kunci) | ✅ SELESAI — 15+ tx live, semua alur terverifikasi (lihat SETUP-PROOF.md §4) |
| README + demo script | ✅ SELESAI — README.md, DEMO-SCRIPT.md |
| Deploy testnet (onyx-1) | ✅ **SELESAI 28 Nov ~22:45 WIB — package + realm LIVE, Render() terverifikasi on-chain (bukti SETUP-PROOF.md §6)** |
| Submit DoraHacks | ❌ JANGAN — sesuai perintah, hanya lapor siap submit |
| Video demo 3 mnt | ⏳ Tugas user (naskah di DEMO-SCRIPT.md) |

## Yang sudah terbukti (bukti di SETUP-PROOF.md)

- **Test 18/18 hijau**: create+validasi, claim+submit, confirm bayar 5000 ugnot,
  reject+resubmit, timeout (SkipHeights), reclaim, cancel, dispute 2 arah
  (bayar adventurer / refund poster), GetQuest copy-safety, Render + escaping.
- **Devnet live** (chain `dev`, gnoweb :8888): quest #0 Resolved,
  #1 Disputed (resolve kunci salah DITOLAK chain — guard arbiter terbukti),
  #2 Cancelled, #3 Resolved via keeper. `EscrowBalance()` = 3000 int64 persis.
- **Dry-run deploy onyx**: `gnokey maketx addpkg --broadcast=false` ke
  `rpc.latest.testnets.gno.land:443` menghasilkan tx MsgAddPkg lengkap & valid.

## Satu-satunya blocker: faucet testnet — SELESAI 28 Nov ~22:45 WIB

- Faucet onyx diklaim via browser (hCaptcha diselesaikan challenge agent,
  tanpa login GitHub): **100 $GNOT** masuk ke
  `g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk` (saldo terverifikasi on-chain
  `100000000ugnot`, lalu deploy — saldo akhir `99309300ugnot`).
- Deploy: package + realm LIVE (bukti §6). gnoweb `latest.testnets.gno.land`
  masih 404 untuk path realm — quirk display gnoweb, BUKAN bukti tidak
  deploy: `Render("")` via `vm/qeval` mengembalikan board live.
- **Sisa blocker submit:** push repo ke GitHub publik (remote belum ada,
  gh belum login — butuh akses user) + video demo 3 mnt (user rekam).

## Syarat resmi (terverifikasi 28 Nov)

- DoraHacks: https://dorahacks.io/hackathon/gnome-tavern/detail
- Hadiah $20.000 GNOT: 1st $2.000, 2nd $1.000, 14 × $500 Builder Awards;
  +$10.000 retention (3 & 6 bulan, bagi yang terus shipping).
- Tema bebas; wajib live di testnet + kode publik + README + video demo.
- Nama proyek TIDAK BOLEH pakai prefix "Gno" — nama kita aman.
- Kriteria judging resmi tidak dipublikasikan; tidak ada syarat KYC/X/fee
  yang tertulis di listing resmi.

## File deliverable

- `README.md` — README submit (cara jalanin, deploy, fungsi, security)
- `RESEARCH.md` — riset + verifikasi DoraHacks 28 Nov + addendum onyx
- `SETUP-PROOF.md` — bukti toolchain, test, devnet tx, faucet, perintah deploy
- `DEMO-SCRIPT.md` — naskah video demo 3 menit
- `p/tavern/v0/tavern.gno` + `tavern_test.gno` — package tipe bersama
- `r/questboard/questboard.gno` + `questboard_test.gno` — realm escrow
- `counter/` — tutorial counter (bukti toolchain)
- `LICENSE` (MIT), `.gitignore` (keys/ tidak ikut commit)
- `keys/` — mnemonic kunci DEV SAJA, mode 600, TIDAK untuk dana asli

## Langkah berikut (untuk parent)

1. ~~Klaim faucet onyx via browser (alamat di atas).~~ ✅ SELESAI 28 Nov.
2. ~~Jalankan 2 perintah deploy di SETUP-PROOF.md §5 → catat URL realm live.~~ ✅ SELESAI — realm live, Render() terverifikasi (§6).
3. User rekam video demo (DEMO-SCRIPT.md).
4. Push repo ke GitHub publik (repo git lokal sudah di-init; remote belum ada — butuh akses user).
5. Submit DoraHacks sebelum 18 Des 08:00 WIB (buffer 1 hari: 17 Des).
