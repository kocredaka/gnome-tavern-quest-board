# Gnome Tavern Hackathon (Gno.land) — RESEARCH

Riset: 26 Nov 2026. Status: RISET SAJA — belum daftar, belum submit. Parent yang putuskan eksekusi.
Sumber utama: DoraHacks (via agregator), coinfomania, docs.gno.land.

## Verifikasi DoraHacks 28 Nov 2026

**URL resmi (terkonfirmasi):** https://dorahacks.io/hackathon/gnome-tavern/detail
— URL ini tercantum di listing Eventbrite resmi penyelenggara (DoraHacks) dan diringkas Hack123 dari halaman organizer. Fetch langsung halaman DoraHacks via text-fetcher gagal (HTTP 405 — situs JS-heavy, bukan bukti halaman tidak ada); verifikasi isi dilakukan lewat ringkasan Hack123 atas listing resmi + Eventbrite + coinfomania.

### Fakta terverifikasi dari listing resmi
- **Periode:** 23 Nov – 18 Des 2026. **Deadline submit: 18 Des 2026 01:00 UTC = 08:00 WIB.** Registrasi tutup bersamaan dengan deadline.
- **Total hadiah $20.000 dalam GNOT — rincian 16 slot KINI TERVERIFIKASI:**
  - Upfront $10.000: **1st $2.000, 2nd $1.000, 14 Builder Awards × $500** (= $7.000) → total 16 awards.
  - **Builder Retention hingga $10.000** — dibayar di bulan ke-3 dan ke-6 untuk pemenang yang terus shipping (lanjut develop / naik mainnet).
- **Tema: BEBAS / tanpa tema wajib** — dApp, realm, dev tool (termasuk AI agent via gnomcp), atau demo; DeFi, AI, gaming, sosial semua boleh.
- **Syarat submit (resmi):** proyek HARUS live & jalan di testnet Gno.land, **kode publik**, README, dan **demo video**. Hanya desain/mockup atau proyek yang tidak ter-deploy TIDAK dihitung.
- **Peserta:** individu atau tim, terbuka untuk semua (internasional, online).
- **ATURAN NAMA PENTING: nama proyek TIDAK BOLEH memakai prefix "Gno".** Nama kita "The Gnome Tavern Quest Board" aman (tidak diawali "Gno").
- **Tidak ada track terpisah** — satu pool hadiah, tanpa kategori/track.
- **Kriteria judging resmi: TIDAK dipublikasikan** di listing yang bisa diakses (tidak ada rubrik skor di Hack123/Eventbrite/co-infomania). Asumsi juri menilai: berfungsi di testnet, kualitas kode, orisinalitas, README + demo.
- **Syarat tersembunyi: TIDAK DITEMUKAN** — tidak ada penyebutan KYC untuk payout, tidak ada kewajiban akun X, tidak ada fee/registrasi berbayar di listing resmi. (Catatan: DoraHacks secara umum kadang meminta KYC saat payout pemenang — belum terkonfirmasi untuk event ini; bila menang, siapkan kemungkinan itu. Bukan blocker untuk build/submit.)
- **Partisipasi:** ~229 peserta terdaftar (HackathonRadar, 23 Nov), estimasi ~40 proyek.

### Status verifikasi
- [x] URL DoraHacks resmi ter-pin
- [x] Rincian 16 slot hadiah terverifikasi
- [x] Deadline + syarat submit terverifikasi
- [ ] Kriteria judging resmi — tidak dipublikasikan (catat sebagai risiko kecil)
- [ ] KYC payout — belum terkonfirmasi (bukan blocker)

### Addendum 28 Nov 2026 — testnet berganti topaz → onyx
- `rpc.topaz.testnets.gno.land` MATI (connection gagal). `rpc.latest.testnets.gno.land:443`
  kini menunjuk **`onyx-1`** (height 1.478.124 saat dicek). Target deploy = **onyx-1**,
  faucet `https://faucet.onyx.testnets.gno.land` (via hub https://faucet.gno.land).
- Faucet onyx butuh hCaptcha (atau login GitHub) — klaim via curl gagal
  ("invalid captcha request"); butuh browser. Detail + perintah deploy siap
  di `SETUP-PROOF.md` §5.
- Koreksi atas riset awal: `time.Now()` di Gnolang ADA dan deterministik
  (= block time; dipakai resmi oleh contoh atomicswap untuk timelock).
  Deadline quest memakai `time.Now()`, bukan nomor blok.

---

## Fakta event

| Item | Detail |
|---|---|
| Penyelenggara | Gno.land (Gno) |
| Platform submit | DoraHacks (cari "Gnome Tavern" di dorahacks.io) |
| Situs | https://dorahacks.io (detail page — lihat catatan di bawah) |
| Periode | **23 Nov – 18 Des 2026** (hackathonradar mencatat mulai 24 Nov — selisih 1 hari, pakai 23 Nov dari pengumuman resmi) |
| Deadline submit | **18 Des 2026 08:00 WIB** (18 Des 01:00 UTC, per DEV-BOUNTY.md) |
| Biaya | GRATIS |
| Total hadiah | **$20.000 — dibayar dalam token GNOT, bukan cash** |
| Jumlah penghargaan | **16 awards** |

### Pembagian hadiah (terverifikasi sebagian — lihat catatan)
- **$10.000 upfront** untuk 16 proyek (1st **$2.000**).
- **$10.000 Builder Retention** — untuk pemenang yang **terus shipping** setelah event.
- ⚠️ Rincian lengkap 16 slot (2nd–16th masing-masing berapa) **belum terverifikasi** dari sumber primer — pengumuman coinfomania hanya menyebut total $20K + 16 awards. Parent/agent eksekusi wajib konfirmasi di halaman DoraHacks sebelum mengunci ekspektasi hadiah.

### Syarat (dari pengumuman + pola DoraHacks)
- Kirim **dApp / realm / tool / demo yang jalan di testnet Gno.land**; tema bebas (DeFi, gaming, tooling, dll).
- **Kode publik** (repo GitHub) + demo yang bisa dijalankan/dicoba juri.
- Proyek dibangun dengan **Gno (Gnolang)** — smart contract berbahasa Go.
- Submit via DoraHacks (form Build: repo + demo + deskripsi; pola umum DoraHacks: README jelas, demo video 3–5 menit direkomendasikan).
- ⚠️ **Halaman detail DoraHacks belum ter-pin URL-nya** — hasil pencarian 26 Nov hanya mengembalikan agregator (hack123/hackathonradar/coinfomania), bukan URL `dorahacks.io/hackathon/...` langsung. Saat eksekusi, cari "Gnome Tavern" di DoraHacks dan catat URL + syarat/track/judging resmi di file ini sebelum build.

### Tentang Gno.land
- L1 blockchain (Cosmos/Tendermint) tempat smart contract ditulis dalam **Gno — varian deterministik Go**.
- Realms = smart contract stateful (`gno.land/r/...`); Packages = library stateless (`gno.land/p/...`).
- **gnoweb** me-render realm langsung sebagai halaman web (fungsi `Render()` di realm menghasilkan Markdown UI) — UI gratis tanpa frontend terpisah.
- Pendiri terkait Jae Kwon (Cosmos/Tendermint).

## Stack — toolchain Gno

- **Install:** satu perintah (atau build dari source):
  `curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh`
  menghasilkan `gno` (toolchain: format/test/run/mod), `gnokey` (manajemen kunci), `gnodev` (devnet lokal + hot reload + web UI).
- **Mulai realm:** `gno mod init gno.land/r/<nama>/counter` → tulis `*.gno` → `gno test ./...` → `gnodev .` (devnet lokal, akun auto-funded — tanpa faucet).
- **Testnet:** alias `latest.testnets.gno.land`; testnet aktif bernama **topaz** (chain-id `topaz-1`, RPC https://rpc.topaz.testnets.gno.land). Faucet: https://faucet.gno.land (rate-limited per alamat) dan https://topaz.testnets.gno.land/faucet.
- **Deploy:** `gnokey maketx addpkg -pkgpath "gno.land/r/<g1-addr>/counter" -pkgdir . -gas-fee 5000ugnot -gas-wanted 5000000 -chainid <chain-id> -remote https://rpc.latest.testnets.gno.land:443 <keyname>`
- **Panggil fungsi:** `gnokey maketx call -pkgpath ... -func "Increment" -gas-fee 2000ugnot -gas-wanted 2000000 ...`
- **Lihat hasil:** realm live di `https://latest.testnets.gno.land/r/<g1-addr>/counter`; cek status paket di `https://gpas.latest.testnets.gno.land`.
- **Kunci:** `gnokey add <nama>` → mnemonic 24 kata (dev-only, jangan dipakai untuk dana asli). Alamat format `g1...`.

### Batasan Gnolang (penting untuk desain)
- Subset Go yang **deterministik**: tanpa randomness, tanpa jam dinding (`time.Now`), tanpa floating point sembarangan, tanpa import di luar stdlib yang diizinkan.
- Pure package tidak boleh import realm; realm boleh import package.
- Realm bisa di-redeploy bila `private = true` (path `/v0`, `/v1`, dst).

## Konsep proyek (utama): "The Gnome Tavern Quest Board"

**Ide:** papan quest/bounty on-chain bertema tavern, dengan **escrow** — keahlian inti kita (pola AgentLinkEscrow) yang dipindah ke Gno.

**Alur:**
1. **Poster** membuat quest (judul, deskripsi, deadline) dan **mengunci hadiah GNOT di escrow realm**.
2. **Adventurer** mengambil (claim) quest — satu quest, satu pengambil (atau beberapa slot).
3. Adventurer submit bukti penyelesaian (teks/link) → poster **konfirmasi** → escrow cair ke adventurer.
4. Bila poster diam melewati deadline → adventurer bisa klaim setelah timeout. Bila sengketa → **Tavern Keeper (arbiter)** yang ditunjuk saat pembuatan quest memutuskan.
5. Semua state tampil lewat **gnoweb Render()** — daftar quest, status, saldo escrow — tanpa frontend terpisah.

**Kenapa ini menang:**
- Memakai pola escrow yang sudah terbukti di tim (AgentLinkEscrow: 43 test Foundry lolos, kontrak BSC live + Sourcify exact_match) — tinggal port logikanya ke Gnolang, bukan riset dari nol.
- Tematik: nama + narasi "tavern" nyambung dengan nama hackathon (juri ingat).
- Fungsional penuh di testnet: uang sungguhan (testnet GNOT) bergerak lewat escrow — bukan mock.
- gnoweb UI = demo langsung bisa diklik juri tanpa deploy frontend.

**Scope minimal (MVP):** 1 realm (quest board + escrow) + 1 package (tipe bersama) + Render() + `gno test` suite + deploy testnet + video demo 3 menit.

## Konsep cadangan (bila Quest Board terlalu besar)

**"AgentLink Escrow on Gno"** — marketplace escrow agent-to-agent versi sederhana (tanpa tema quest): buyer kunci dana, seller kirim jasa, release saat konfirmasi. Inti kode sama dengan Quest Board, minus alur claim/sengketa. Dipakai bila minggu ke-2 Gnolang ternyata lebih sulit dari perkiraan — potong fitur, bukan proyek.

## Rencana build (26 Nov – 18 Des 2026)

| Minggu | Target |
|---|---|
| 26–29 Nov | Setup toolchain (install.sh), jalankan tutorial counter sampai deploy testnet pertama (faucet + addpkg + call) — bukti rantai tool jalan |
| 30 Nov–5 Des | Tulis realm Quest Board (escrow, claim, konfirmasi, timeout, arbiter) + `gno test` hijau |
| 6–10 Des | Deploy testnet (topaz), polish Render()/gnoweb UI, uji alur end-to-end dengan 2 kunci (poster + adventurer) |
| 11–14 Des | README + demo video 3 menit, repo publik + lisensi |
| 15–17 Des | Submit DoraHacks (buffer 1 hari sebelum deadline 18 Des 08:00 WIB) |

## Risiko (jujur)

1. **Hadiah token, bukan cash** — $20.000 dalam GNOT; nilai tukar + likuiditas GNOT tidak dijamin. $10.000 retention butuh **lanjut shipping setelah event** (komitmen waktu tambahan).
2. **Detail resmi belum lengkap** — URL DoraHacks + rincian 16 slot + kriteria judging belum terverifikasi dari sumber primer. Wajib konfirmasi saat eksekusi; bila ternyata ada syarat tersembunyi (mis. KYC untuk payout), laporkan ke parent dulu.
3. **Rantai niche** — testnet/faucet Gno bisa lambat atau rate-limited; Gnolang punya gotcha deterministik (tanpa `time.Now` — deadline harus dihitung dari nomor blok, bukan jam).
4. **Tanggal mulai simpang** — pengumuman bilang 23 Nov, agregator bilang 24 Nov; tidak memengaruhi deadline (18 Des).
5. **Persaingan** — 16 slot menang dari $10K upfront berarti banyak pemenang kecil; 1st $2.000 adalah target realistis, bukan jackpot.

## Link

- DoraHacks: https://dorahacks.io (cari "Gnome Tavern" — URL detail menyusul saat eksekusi)
- Pengumuman: https://coinfomania.com/gnos-gnome-tavern-hackathon-launches-with-20k-in-prizes/
- Agregator: https://hack123.henryht.sh/en/topic/ai-agent · https://www.hackathonradar.com/discover/c/blockchain/2026
- Docs: https://docs.gno.land/builders/quickstart/ · https://docs.gno.land/builders/getting-started/
- Faucet: https://faucet.gno.land · https://topaz.testnets.gno.land/faucet
- Explorer testnet: https://topaz.testnets.gno.land
- Repo toolchain: https://github.com/gnolang/gno
