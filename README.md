# 🍺 The Gnome Tavern Quest Board

**An on-chain quest/bounty board with escrow, built in Gno for the [Gnome Tavern Hackathon](https://dorahacks.io/hackathon/gnome-tavern/detail) ($20,000 in GNOT, 23 Nov – 18 Dec 2026).**

Post a quest, lock the reward in escrow, and let an adventurer earn it. If the
poster goes silent, the adventurer can claim after the deadline. If they
disagree, the Tavern Keeper (arbiter) settles it. No separate frontend — the
whole board renders as a web page straight from the realm via gnoweb.

## How it works

1. **Poster** creates a quest (title, description, deadline) and locks the
   reward in escrow: `CreateQuest` (send ugnot with the call).
2. **Adventurer** claims an open quest: `ClaimQuest` — one quest, one taker.
3. Adventurer submits proof (text/link): `SubmitProof`. Poster confirms:
   `ConfirmComplete` → the escrow pays the adventurer.
4. Poster silent past the deadline? Adventurer claims: `ClaimTimeout`.
   Quest expired unclaimed/unsubmitted? Poster reclaims: `ReclaimExpired`.
   Poster changed their mind before anyone claims? `CancelQuest` refunds.
5. Dispute? Either side opens one (`OpenDispute`); the arbiter named at
   creation decides (`ResolveDispute`) — adventurer or poster gets the funds.

Deadlines use Gno block time (`time.Now()`), so they are deterministic.
All state is visible in `Render()` — the board, escrow balance, and per-quest
detail pages.

## Live on testnet

> **Status 28 Nov 2026:** deployed and live on the public onyx-1 testnet —
> package + realm deployed, `Render()` verified on-chain via `vm/qeval`
> (see `SETUP-PROOF.md` §6). Re-verified 17 Dec 2026: board renders live,
> escrow locked 0 ugnot, 0 quests.

- Realm:
  `https://latest.testnets.gno.land/r/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/questboard`
- Package:
  `gno.land/p/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/tavern/v0`

## Project layout

```
gnowork.toml                  workspace marker (links p/ and r/ locally)
p/tavern/v0/                  pure package: Quest type, Status, validation,
                              markdown escaping (no state, no coins)
  tavern.gno
  tavern_test.gno             6 tests
r/questboard/                 the realm: escrow, lifecycle, Render()
  questboard.gno
  questboard_test.gno         11 tests (incl. full lifecycle + dispute + timeout)
counter/                      Gno quickstart tutorial realm (toolchain proof)
SETUP-PROOF.md                toolchain + devnet evidence, tx hashes, faucet status
DEMO-SCRIPT.md                3-minute demo script
```

## Run it locally

Prerequisites: Go 1.23+, then install the Gno toolchain:

```bash
curl -fsSL https://raw.githubusercontent.com/gnolang/gno/master/misc/install.sh | sh
export PATH=$HOME/.gno/bin:/usr/local/go/bin:$PATH GNOROOT=$HOME/gno-src
# GNOROOT must point at a Gno source checkout (v1.8.0):
git clone --depth 1 --branch v1.8.0 https://github.com/gnolang/gno.git ~/gno-src
```

Tests (18 total, all green):

```bash
cd <this repo>
gno test ./...
```

Devnet with a live board (prefunded poster/adventurer/arbiter):

```bash
gnodev local \
  -add-account g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk=1000000000ugnot \
  -add-account g1ppe2kp08pelzc9f59fdyfv0p98alhkqt80lzfd=1000000000ugnot \
  -add-account g1wymu47drhr0kuq2098m792lytgtj2nyx77yrsm=1000000000ugnot \
  -web-listener 127.0.0.1:8888 -node-rpc-listener 127.0.0.1:26657
# board: http://127.0.0.1:8888/r/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/questboard
```

Try the flow (two keys; replace `<key>` with your gnokey names):

```bash
R="gno.land/r/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/questboard"
gnokey maketx call -pkgpath "$R" -func CreateQuest -args "Slay the cave rats" \
  -args "Clear the cellar." -args "<arbiter-address>" -args 24 \
  -send 5000ugnot -gas-fee 5000ugnot -gas-wanted 5000000 -chainid dev \
  -remote 127.0.0.1:26657 <poster-key>
gnokey maketx call -pkgpath "$R" -func ClaimQuest -args 0 \
  -gas-fee 5000ugnot -gas-wanted 5000000 -chainid dev -remote 127.0.0.1:26657 <adventurer-key>
gnokey maketx call -pkgpath "$R" -func SubmitProof -args 0 -args "https://example.com/proof" \
  -gas-fee 5000ugnot -gas-wanted 5000000 -chainid dev -remote 127.0.0.1:26657 <adventurer-key>
gnokey maketx call -pkgpath "$R" -func ConfirmComplete -args 0 \
  -gas-fee 5000ugnot -gas-wanted 5000000 -chainid dev -remote 127.0.0.1:26657 <poster-key>
```

## Deploy to testnet (onyx-1)

The active testnet is **onyx** (chain-id `onyx-1`,
`https://rpc.latest.testnets.gno.land:443`). Topaz RPC is offline.

1. Fund the deployer `g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk` at
   https://faucet.gno.land (pick the onyx faucet, solve the captcha).
2. Deploy the package first, then the realm:

```bash
export PATH=$HOME/.gno/bin:/usr/local/go/bin:$PATH GNOROOT=$HOME/gno-src
gnokey maketx addpkg -pkgpath "gno.land/p/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/tavern/v0" \
  -pkgdir ./p/tavern/v0 -gas-fee 5000ugnot -gas-wanted 5000000 \
  -chainid onyx-1 -remote https://rpc.latest.testnets.gno.land:443 <keyname>
gnokey maketx addpkg -pkgpath "gno.land/r/g12nvdsrghgwnuvjm0u7z4x68cp0x9gjmqtnnngk/questboard" \
  -pkgdir ./r/questboard -gas-fee 5000ugnot -gas-wanted 5000000 \
  -chainid onyx-1 -remote https://rpc.latest.testnets.gno.land:443 <keyname>
```

## Functions

| Function | Who | What |
|---|---|---|
| `CreateQuest(title, desc, arbiter, deadlineHours)` + send ugnot | poster (EOA) | posts quest, locks reward |
| `ClaimQuest(id)` | adventurer | takes an open quest |
| `SubmitProof(id, proof)` | adventurer | submits proof text/link |
| `ConfirmComplete(id)` | poster | releases escrow to adventurer |
| `RejectProof(id)` | poster | sends quest back for better proof |
| `ClaimTimeout(id)` | adventurer | claims reward after deadline, poster silent |
| `ReclaimExpired(id)` | poster | refunds expired open/claimed quest |
| `CancelQuest(id)` | poster | cancels open quest, refunds |
| `OpenDispute(id)` | poster/adventurer | opens a dispute |
| `ResolveDispute(id, payAdventurer)` | arbiter | settles the dispute |
| `GetQuest(id)` / `QuestCount()` / `EscrowLocked()` / `EscrowBalance()` | anyone | reads (values, never stored pointers) |
| `Render(path)` | gnoweb | board + per-quest pages |

## Security notes

- `CreateQuest` pairs `cur.Previous().IsUserCall()` with
  `unsafe.OriginSend()`: only a direct EOA call guarantees the sent coins
  actually landed at the realm (see Gno docs, "Verifying inbound Coin
  payments"). Never one without the other.
- Payouts mint a fresh `BankerTypeRealmSend` banker per call and never
  store it — a stored banker would be an irrevocable spending grant.
- `Render()` never embeds raw user text: titles, descriptions and proofs
  pass through `tavern.EscapeInline` first.
- `GetQuest` returns a value copy, never a pointer to stored state.

## Hackathon

- Event: Gnome Tavern Hackathon by Gno.land — DoraHacks:
  https://dorahacks.io/hackathon/gnome-tavern/detail
- 23 Nov – 18 Dec 2026 (submit by 18 Dec 01:00 UTC / 08:00 WIB).
- $20,000 in GNOT: 1st $2,000, 2nd $1,000, 14 × $500 Builder Awards,
  plus up to $10,000 Builder Retention at 3 and 6 months.
- Rules: any theme; must be live on the Gno.land testnet with public code,
  README and demo video; project names may not use the "Gno" prefix.

## License

MIT — see `LICENSE`.
