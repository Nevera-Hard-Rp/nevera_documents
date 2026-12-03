<p align="center">
  <img src="https://i.ibb.co/jP98Khyh/Nevera-Printers-Real-Documents-Real-Roleplay.png" alt="NEVERA Documents - Real Printers, Real Documents, Real Roleplay" width="100%">
</p>

# NEVERA Documents – Advanced Printers, ID & Document System for FiveM

Place real printers in the world, load them with paper and toner, and print business cards, A5 and A4 documents. The same system issues **official cards**: ID cards, licences, job passes and police badge wallets. Each card is bound to the real character, has an in-game studio photo, a serial number in a central registry, a status history and anti-forgery checks. Built for Hard-RP servers: every action is checked on the server.

**Version 1.0.0** · QBCore (tested) · Qbox / ESX (bridge included) · ox_inventory · ox_target · ox_lib · oxmysql

📖 Docs: https://nevera-hard-rp.com/Nevera-Docs/#/docs/documents/overview
💬 Support: https://discord.gg/MUw2uR5MZ6
🛒 Tebex: *(link)*

> This repository holds the **public files only**: config, locales, install files, SQL migrations, changelog and version file.
> The resource itself is sold on Tebex and protected with Cfx.re Asset Escrow.

---

## Features

### Printers
- **Three printer sizes** (small, medium, large), each with its own paper capacity, speed and toner
- **Place anywhere** with a ghost preview: scroll to rotate, ENTER to confirm, ESC / right mouse to cancel
- **Access per printer:** public, job only, or locked with a 4-digit code
- **Code lockout:** 3 wrong codes in 5 minutes lock the player out of that printer for 5 minutes (per Rockstar license, a reconnect does not reset it)
- **Paper in packs** of 50 sheets, **black & white or colour** printing, toner must match the printer size
- **Formats:** business card, A5, A4. Image by direct link from allowed hosts
- **Supply stash** per printer: paper and the matching toner only, owner and admin only
- **Status and print history** with the character name

### Official cards
- **56 card designs in 6 categories:** personal, official, business, insurance, access and job passes. One shared layout, every field in the same place on every card
- **Bound to the real character.** Name, surname, date of birth and citizen ID are read from the recipient. The issuer cannot type an identity
- **Pick the recipient** from a nearby list (nearest preselected) or by server ID within 3 m
- **In-game studio photo:** a short studio shot with backdrop, light and camera. Stored in the database, the item only holds a reference
- **Accessories for the photo** (glasses, hat, mask, earrings, chain): `auto`, `refuse` or `allow`. Declining means no photo and no charge
- **Who may issue:** the boss of the card's job plus appointed issuers. Issuers must be on duty
- **First ID card desk:** an NPC at the police station issues the first ID card when no police issuer is on duty
- **Weapon licences are police-only.** `personal_weaponlicense` unlocks buying a weapon (`licences.weapon`). `weapons_carry_license` unlocks carrying one (`licences.weapon_carry`). An active, unexpired card writes the flag. Revoke, loss, theft or expiry clears it. Ammunation does not sell the licence
- **Expiry** per card, with a red EXPIRED stamp. Prices and validity per card in the config
- **Your server name** printed on every card. Change it to your own server name in `config.lua` (`Config.ServerName`), with your own font, colour and effect
- **Live hologram** on the photo of every valid card (optional seal shine)

### Police badge wallets
- Leather wallet with an ID card on the left and a **metal badge** on the right
- **6 units:** LSPD, BCSO, SAHP, SWAT, Port Police and Traffic Division
- **Normal, Command Staff and Inspector / Detective** wallets (14 in total), **39 badges**
- The badge and the wallet are picked from the recipient's **job and grade**. The client never chooses an image
- The same police printer issues the weapon cards that set `licences.weapon` and `licences.weapon_carry`

### Document registry, status and history
- Every official card has a **serial number** in a central registry
- **Statuses:** active, lost, stolen, revoked, revoked (left the job), replaced
- **Full history** for each document: who changed what, when and why
- **Left the job:** job cards and badge wallets are revoked automatically when the holder leaves the job, and the red banner shows on the first open

### Show a document
- Show a card or a printed A4 / A5 page to the nearest player. The item **stays with the owner**
- From the inventory (**Show** button with an eye icon on NextGen), from a target on the player, from the radial menu, with a key, or with `/badge` and `/showid`
- The viewer sees the card with **"Shown by: Name"**, the status banner and the hologram. It closes on ESC or after 15 seconds
- Showing someone else's card shows **NOT THE HOLDER**. Cooldown and rate limit per player

### Duplicate desk
- NPC desk for a **new copy** of one or all of the player's documents
- New serial number, same data, same photo and **same expiry** (a duplicate is not a renewal)
- The old serial becomes **replaced in the same database transaction**
- Price per document, per-visit and daily limits in the config

### Anti-forgery
- **Hidden printer trace** in every official document (which printer, who, when)
- **✓ VERIFIED** and a live hologram on genuine cards
- **PRINT COPY watermark** on free-image business cards
- **Police check:** VALID, EXPIRED, REVOKED, LOST, STOLEN, NOT OWNER or forgery. A forgery alerts the admins and shows the printer trace. Plain printed paper shows **Not an official document**, without an alert

### Safety and recovery
- **Issue journal:** if the server stops between payment and handing over the item, the next start refunds the money, the paper and the toner, and removes the unfinished card
- Offline refunds are paid once when the player comes back. Double payouts are blocked in the database
- **Hourly limits** per player, per printer and for cards
- **In-game admin alerts** with sound, `/printer_abuse`, `/printer_goto`, `/printer_back`
- **Discord webhooks** for cards, prints and alerts. URLs live in `server.secrets.cfg`, never in the config. Sent from a queue so prints never wait on HTTP

### General
- **Admin commands** with a required reason, written to an audit table
- **5 languages:** English, Croatian, German, Spanish, French
- **Version check** against GitHub on start (one request, nothing about your server is sent)
- **Performance:** 0.00–0.01 ms idle, no per-frame loops, printers spawn within 50 m

## Requirements

`oxmysql` · `ox_lib` · `ox_inventory` · `ox_target` · QBCore, Qbox or ESX

Tested on QBCore. Qbox and ESX bridges are included but not fully tested yet.
Works on **MySQL 8** and **MariaDB**.

Optional for the studio photo: `screencapture` or `screenshot-basic`. Without either, the game's built-in headshot is used.

## Install

1. Put `nevera_documents` in `resources`
2. Paste the items from `install/items_ox_inventory.lua` into `ox_inventory/data/items.lua`
3. Copy `install/images/*` to `ox_inventory/web/images/`
4. **NextGen inventory only:** add the block from `install/nextgen_item_buttons.lua` to `nextgenfivem/config/item-buttons.lua` and copy `nevera_show.svg` to `ox_inventory/web/build/icons/`
5. `server.cfg` (see `install/server.cfg.example`):

```cfg
ensure oxmysql
ensure ox_lib
ensure ox_inventory
ensure ox_target
ensure screencapture      # optional, for the studio photo
ensure nevera_documents

add_ace group.admin nevera_documents.admin allow
```

6. `server.secrets.cfg` (optional webhooks). Use `set`, not `setr`, so clients never see them:

```cfg
set nevera_documents_webhook_cards  "https://discord.com/api/webhooks/..."
set nevera_documents_webhook_prints "https://discord.com/api/webhooks/..."
set nevera_documents_webhook_alerts "https://discord.com/api/webhooks/..."
```

7. Restart the server. The SQL runs by itself (migrations 001–015).

## Weapon licences (police only)

- `personal_weaponlicense` sets `metadata.licences.weapon` (buying a weapon). `weapons_carry_license` sets `metadata.licences.weapon_carry` (carrying one)
- The flag is `true` only while the holder has an **active, unexpired** card. Revoked, lost, stolen or expired cards clear it. A duplicate keeps it
- The flag is re-read when the card is issued, when its status changes, on a duplicate and when the character loads. `/printer_fixlicences` refreshes it by hand
- ox_inventory shops with `license = 'weapon'` (for example Ammunation) then sell weapons only to players with the police card
- **To make it police-only**, remove the licence purchase point for `weapon` in `ox_inventory/data/licenses.lua`. Otherwise players can still buy the flag there
- ESX: the flag is written to `user_licenses`
- The issuer **picks** the category and the weapon type from `Config.WeaponLicenceCategories` and `Config.WeaponTypes`. The type list follows the chosen category. The category is only printed on the card. It does not limit the shop
- The licence number on the card is the card serial (NR…), filled in automatically
- Both lists are in `config.lua`. Add, remove or rename entries as you like. An empty list skips that field. A broken entry prints one warning in the console on start:

```lua
Config.WeaponLicenceCategories = {
    { value = 'B', label = 'B - Handguns' },
    { value = 'C', label = 'C - Long guns' },
    { value = 'D', label = 'D - Hunting / sport' },
    { value = 'S', label = 'S - Security' },   -- your own category
}
Config.WeaponTypes = {
    B = { 'Pistol', 'Revolver' },
    C = { 'Rifle', 'Shotgun' },
    D = { 'Hunting rifle', 'Sport' },
    S = { 'Pistol', 'Taser' },                 -- types for it
}
```

**Quick test:** issue a Weapon licence to a player → Ammunation sells a pistol. `/printer_docstatus <serial> revoked <reason>` → refused. `/printer_docstatus <serial> active <reason>` → sells again. Full steps: [Docs → Official Cards](https://nevera-hard-rp.com/Nevera-Docs/#/docs/documents/official-cards).

## Selling printers, paper and toner

NEVERA Documents **does not include a shop and does not set any prices.** You decide where players can buy supplies and how much they cost.

- Add the items to any shop you already use: `ox_inventory/data/shops.lua`, your own shop script, a job shop or a black market
- A ready example with all items is in `install/shops_example.lua`. Every price there is `0` on purpose: **set your own price for each product**
- Items to sell: `printer_small`, `printer_medium`, `printer_large`, `paper_a4`, `toner_small_bw`, `toner_small_color`, `toner_medium_bw`, `toner_medium_color`, `toner_large_bw`, `toner_large_color`
- **Do not sell** `document_business_card`, `document_medium` or `printed_a4`. The script creates them when something is printed or issued
- Prices for **issuing official cards** and for the **duplicate desk** are set in `config.lua` (`Config.CardTemplates`, `Config.DuplicateDesk.price`)

## Commands

Admin commands need `nevera_documents.admin`.

| Command | What it does |
|---|---|
| `/printer_lock [id] [code] [reason]` | Lock a printer with a code |
| `/printer_unlock [id] [reason]` | Unlock without the code |
| `/printer_job [id] [job] [reason]` | Restrict to one job |
| `/printer_public [id] [reason]` | Make public |
| `/printer_docstatus` | Change a document status |
| `/printer_dochistory [serial]` | Show the status history of a document |
| `/printer_journal` | List unfinished issues that need an admin |
| `/printer_journal_fix [token] [reason]` | Close one journal row |
| `/printer_fixicons [id]` | Repair old item icons for one player, or everyone online |
| `/printer_fixlicences [id\|all] [reason]` | Re-read weapon licences from the registry for one player or everyone online |
| `/printer_abuse` | List recent abuse alerts |
| `/printer_goto [player id]` | Teleport to a player (or the last alert) |
| `/printer_back` | Return to where you were before `/printer_goto` |
| `/printer_cardpreview [templateId]` | Preview a card layout, no print, no charge |
| `/printer_studiotest` | Test the studio photo framing on yourself |

Player commands: `/badge` (show badge wallet), `/showid` (show ID card). Names in `Config.QuickShow`. Keys **Show badge** and **Show ID card** can be bound in the FiveM key settings.

## Exports

Server: `GetDocument(serial)`, `IsDocumentValid(serial)`, `GetDocumentsByCitizen(cid)`, `GetFirstIdDesk()`
Client: `usePrinter`, `viewDocument`

Server exports only answer resources listed in `Config.ExportAllowlist`. It is **empty by default**: add the resources that may read documents, for example `Nevera_Court` or your MDT.

## Config highlights

| Key | What it does |
|---|---|
| `Config.CardTemplates` / `CardTemplateLayout` / `CardLayouts` | Cards, fields, price, validity, issuer job, positions |
| `Config.ServerName` | Server name on every card (text, font, colour, effect) |
| `Config.WeaponLicenceCategories` / `Config.WeaponTypes` | Lists the police pick from on weapon licences |
| `grantsLicence` (per card) | Card that writes `metadata.licences.<key>` while it is active and not expired (`weapon`, `weapon_carry`) |
| `Config.PhotoStudio` | Studio photo, camera, light, accessory rules |
| `Config.PhotoHologram` | Hologram on the photo, size, optional seal shine |
| `Config.FirstIdDesk` | Police station NPC for the first ID card |
| `Config.DuplicateDesk` | Duplicate desk: price, limits, locations |
| `Config.ShowCard` / `Config.QuickShow` | Show distance, cooldown, auto close, commands |
| `Config.Verify` | Jobs that may check cards (default `police`, `sheriff`), on duty, distance |
| `Config.Limits` | Prints and cards per hour |
| `Config.BadgeWallet` | Police units, ranks, badges and wallets |
| `Config.Currency` | Money symbol and position |
| `Config.Locale` | `en`, `hr`, `de`, `es`, `fr` |
| `Config.Debug` | `Enabled` (debug prints) and `AllowSelfTarget` (test only). **Keep both `false` live** |

> **Job names:** `issuerJob` in `Config.CardTemplates` and the jobs in `Config.BadgeWallet` are examples from the NEVERA server (`doj`, `nadzornik`, `kobre`, …). Change them to the jobs on your server.

## Version check

On start the server asks GitHub once whether this copy is the latest release. Turn it off with `set nevera_documents_versioncheck 0`.

## Known limits

- If the server stops in the exact millisecond between taking the money and writing the amount, or between giving the item and marking it given, an admin may need to fix that one issue with `/printer_journal`.
- A duplicate keeps the original expiry. There is no renewal desk in 1.0.0.
- If a weapon card expires while the player is online, the licence flag is cleared on the next character load or with `/printer_fixlicences`.

## What is open in the escrowed resource

**Open:** `config.lua`, `locales/`, `sql/`, `html/`, `install/`, `bridge/`, `shared/enums.lua`, `shared/url.lua`
**Encrypted:** `server/`, `client/`, the rest of `shared/`

## License

Paid resource, one server per purchase. No resale, sharing or redistribution. See [`LICENSE`](LICENSE).

## Changelog

See [`CHANGELOG.md`](CHANGELOG.md).

---

**Developed by FeniX — NEVERA DEVELOPMENT**
