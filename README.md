<p align="center">
  <img src="https://i.ibb.co/jP98Khyh/Nevera-Printers-Real-Documents-Real-Roleplay.png" alt="NEVERA Documents - Real Printers, Real Documents, Real Roleplay" width="100%">
</p>

# NEVERA Documents – Advanced Printers, ID & Document System for FiveM

Place real printers in the world, load them with paper and toner, and print business cards, A5 and A4 documents. The same system issues **official cards**: ID cards, licences, job passes and police badge wallets. Each card is bound to the real character, has an in-game studio photo, a serial number in a central registry, a status history and anti-forgery checks. Built for Hard-RP servers: every action is checked on the server.

**Version 1.0.0** · QBCore · Qbox · ESX · ox_inventory or qb-inventory · ox_target or qb-target · ox_lib · oxmysql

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
- **Nothing is lost on pick up:** loaded paper comes back as full packs plus one partial pack ("Sheets left: 49"), loaded toner as a cartridge with its level ("Toner left: 87%"). Loading a new cartridge gives the old one back the same way. Partial packs and cartridges load with what is left in them and are used first
- **Status and print history** with the character name

### Official cards
- **55+ card designs in 8 categories:** personal documents, official accreditations, political parties, gangs, business, insurance, access passes and job cards. One shared layout, every field in the same place on every card
- **Bound to the real character.** Name, surname, date of birth and citizen ID are read from the recipient. The issuer cannot type an identity
- **Pick the recipient** from a nearby list (nearest preselected) or by server ID within 3 m
- **In-game studio photo:** a short studio shot with backdrop, light and camera. Stored in the database, the item only holds a reference
- **Accessories for the photo** (glasses, hat, mask, earrings, chain): `auto`, `refuse` or `allow`. Declining means no photo and no charge
- **Who may issue:** the boss of the card's job plus appointed issuers. Issuers must be on duty
- **First ID card desk:** an NPC at the police station issues the first ID card when no police issuer is on duty
- **Weapon licences are police-only.** `personal_weaponlicense` unlocks buying a weapon (`licences.weapon`). `weapons_carry_license` unlocks carrying one (`licences.weapon_carry`). An active, unexpired card writes the flag. Revoke, loss, theft or expiry clears it. Ammunation does not sell the licence
- The issuer **picks** the category and the weapon type from `Config.WeaponLicenceCategories` and `Config.WeaponTypes`. The type list follows the category. The licence number is the card serial (DOC…), not a typed field. The category is printed on the card and does not limit the shop

### Card levels
`Config.CardLevels` gives each card its own Category list and a Privileges list for that category. One card never uses another card's levels. `privileges['*']` is the list used when that category has no list of its own. A driver licence offers AM through D; B then offers Standard or Instructor, and CE also offers Hazardous goods (ADR). The Driver class line prints both as `B · Instructor`. The serial stays in the ID box. A bodyguard card has no category; its Privileges list is `privileges['*']`. Taxi and marijuana-use cards are not in this table. The server rejects a category or a privilege that is not in that card's list. Old cards keep the text they were printed with.
- **Expiry** per card, with a red EXPIRED stamp. Prices and validity per card in the config
- **Your server name** printed on every card. Change it to your own server name in `config.lua` (`Config.ServerName`), with your own font, colour and effect
- **Live hologram** on the photo of every valid card (optional seal shine)

### Universal job cards
- **Any job** without its own card art gets two cards in the job colour: a silver **Worker card** and a gold **Manager card**
- **Optional job logo** on both cards (`Config.JobCards.logos`, file in `html/img/joblogos/`)
- Job officers print Manager cards, the manager prints Worker cards for their own job. The right is a database row, not the item
- Job access cards (`access_*`): Position is the recipient's rank, Department and Access level are picked from `Config.JobCardOptions`

### Police badge wallets
- Leather wallet with an ID card on the left and a **metal badge** on the right
- **LSPD** (`police`) and **BCSO** (`sheriff`) ready to use. **SAHP** and **SWAT** are included as optional sets in `Config.BadgeWallet.units`
- **Normal, Command Staff and Inspector / Detective** wallets (10 in total), **29 badges**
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
- The viewer sees the card with **"Shown by: Name"**, the status banner and the hologram
- By default the shown card opens in the **top-right corner** (`Config.ShowCard.position = 'corner'`, `cornerAnchor = 'top-right'`), `cornerWidth` vh wide (22), inset by `cornerOffset` (top 16 vh sits under ox_lib notifications, side and bottom 2 vh). The corner does not lock movement or voice. It closes by itself after `cornerSeconds` (8). `expandKey` (E) enlarges it to the center at `expandedSize` percent of the screen width (35, allowed 25–90; server owners change it in `config.lua`), same aspect, scaled with the text, photo and hologram. A tall wallet or A4/A5 page shrinks to the screen height instead of leaving the frame. The corner countdown **stops** while it is enlarged, and the card stays until ESC or a click, but never longer than `expandedMaxSeconds` (30). Returning to the corner starts the 8 second countdown again. ESC closes both. Open (own card) stays at the old size
- `position = 'center'` keeps the old centered view and the `autoClose` seconds (15)
- When `allowPlayerChoice` is true, laptop **Settings** has **Shown documents: Corner / Center** and **Corner position** (top right, top left, bottom right, bottom left, left centre, right centre), saved per player. Bottom anchors can overlap the minimap or the speedometer, depending on the HUD. Open (own card, from the laptop or the inventory) stays centered with focus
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
- **Performance:** 0.00–0.01 ms idle, 0.02 ms with the laptop open (resmon, QBCore test server), no per-frame loops, printers spawn within 50 m and despawn beyond 60 m

## Requirements

Required: `oxmysql` · `ox_lib` · one framework · one inventory · one target. Inventory and target are found on their own (`Config.Inventory` / `Config.Target` = `'auto'`).

| | Supported |
|---|---|
| Framework | QBCore · Qbox · ESX (all tested) |
| Inventory | `ox_inventory` (tested on QBCore, Qbox, ESX; NextGen UI supported) · `qb-inventory` (tested on QBCore) · `ps-inventory` (bridge included, not tested yet) |
| Target | `ox_target` · `qb-target` |

- **ESX** needs `ox_inventory`. The default ESX inventory is not supported. The driving licence check reads `esx_license` (`drive`, `drive_bike`, `drive_truck`)
- `qs-inventory` and other inventories are not supported in 1.0.0
Works on **MySQL 8** and **MariaDB**.

**Recommended — studio photo:** [`screencapture`](https://github.com/itschip/screencapture) (or `screenshot-basic`). It gives the green-screen studio shot on QBCore, Qbox and ESX. Without it the card still gets a photo, but only the game's plain built-in headshot, with no studio camera.

## Install

1. Put `nevera_documents` in `resources`
2. Add the items. After any change to an items file, restart the whole server (restarting only the inventory leaves the old item list in memory).
   - **ox_inventory:** paste `install/items_ox_inventory.lua` into `ox_inventory/data/items.lua`. Keep `document_business_card` and `document_medium` at `stack = false` (a stack merges two different cards into one item)
   - **qb-inventory / ps-inventory:** paste `install/items_qb.lua` into `qb-core/shared/items.lua`
3. Copy `install/images/*` to the inventory image folder: `ox_inventory/web/images/` or `qb-inventory/html/images/` (`ps-inventory/html/images/`)
4. **NextGen inventory only:** add the block from `install/nextgen_item_buttons.lua` to `nextgenfivem/config/item-buttons.lua` and copy `nevera_show.svg` to `ox_inventory/web/build/icons/`
5. `server.cfg` (see `install/server.cfg.example`):

```cfg
ensure oxmysql
ensure ox_lib
ensure ox_inventory       # or qb-inventory / ps-inventory
ensure ox_target          # or qb-target
ensure screencapture      # recommended, green-screen studio photo
ensure nevera_documents

add_ace group.admin nevera_documents.admin allow
```

6. `server.secrets.cfg` (optional webhooks). Use `set`, not `setr`, so clients never see them:

```cfg
set nevera_documents_webhook_cards  "https://discord.com/api/webhooks/..."
set nevera_documents_webhook_prints "https://discord.com/api/webhooks/..."
set nevera_documents_webhook_alerts "https://discord.com/api/webhooks/..."
```

7. Restart the server. The SQL runs by itself (migrations 001–018).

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
| `/printer_abuse` | List recent abuse alerts |
| `/printer_goto [player id]` | Teleport to a player (or the last alert) |
| `/printer_back` | Return to where you were before `/printer_goto` |
| `/printer_cardpreview [templateId]` | Preview a card layout, no print, no charge |
| `/printer_studiotest` | Test the studio photo framing on yourself |
| `/closedoc` | Close a stuck card and drop NUI focus |

Player commands: `/badge` (show badge wallet), `/showid` (show ID card), `/closedoc` (close a card that will not go away). Names in `Config.QuickShow`. Keys **Show badge** and **Show ID card** can be bound in the FiveM key settings.

## Item names

Card and app names in the laptop come from the locales (5 languages). The item names in the inventory come from `ox_inventory/data/items.lua` and have one language. Change the `label` there if your server uses another language.

## Laptop

Use the item `documents_laptop` (see `install/items_ox_inventory.lua` and `install/images/documents_laptop.png`). `Config.Laptop.enabled` turns it on. `Config.Laptop.command` is optional; `''` registers no command.

Every job can open the laptop. Home is the first screen: greeting, up to four app tiles the player may open, cards that expire soon, recent documents with a live preview of the first one, and the footer counts (documents, printers, issuers, issued cards, and journal errors for an admin). The server sends only the apps that player may see. Settings is always in the side list. `Config.Laptop.expiringDays` (default 30, allowed 1–365) is how many days ahead Home lists the player's own active cards that have an expiry. Cards with no expiry are not listed.

| App | Who sees it |
|---|---|
| Home | Everyone who opens the laptop. |
| Guide | Everyone. Step-by-step help per role (player, admin, job boss, job officer, job manager, party leader, police). `Config.Laptop.guide = false` hides it. See In-game Guide below. |
| Organisation | Admin, party leaders and gang bosses. Tabs Political parties / Gangs: members, functions and colour. See Membership cards below. |
| My Documents | Everyone. One row per card: icon, name, serial, status. Open, Show and Report Lost sit under the preview of the selected card. Report Lost asks Yes or No before the report is sent. Show uses the same nearest-player rule as the inventory. |
| Price List | Everyone. Cards their job may issue, with a picture and the price. A player with no job sees the personal documents from the public desk. A price of 0 is shown as Free. |
| Document Registry | Verify jobs, issuers, and admins. Search by serial or name (at least 3 characters). A result opens the card with the holder's photo and its status history. The photo is sent only to players who may open the registry. Issued and expiry on the preview use the same day.month.year as the printed card. An admin (`nevera_documents.admin`) can set Active, Lost, Stolen or Revoked, with a reason. That uses the same status change as `/printer_docstatus`. |
| My Printers | Members of a job that owns printers. A click sets a waypoint. It does not print. |
| Issuers | The job boss, same rule as Manage Issuers on the printer. Pick one of your printers first. Empty places are shown up to `Config.MaxIssuersPerJob`, so the boss can see free slots. |
| Jobs | Admin, Job officers and Job managers. Colour, the manager list and, for an admin, the officer list. Printing stays at a printer. |
| Print | Anyone who can use a printer. A public printer is for everyone; a job printer is for that job. Stand next to it. Categories follow `Config.Laptop.categoryOrder`. A category opens a gallery of its cards. Documents are A4, A5 and a free image. Official cards show a live preview while you fill the form. The police badge wallet draws the open wallet for the recipient's job and grade (ID on the left, badge on the right, typed badge number updates as you type). A recipient with no matching badge gets the note "No badge for this job/grade". Above Print, the card form shows recipient, price, valid until and print mode from the data already sent. The server still decides the real price. Colour printing, including official cards, needs colour toner. Black and white toner leaves Colour grey. The print button stays grey with "Go to a printer" when none is in range. A locked printer asks for the code before it prints. |
| Printer | Shown at that printer. Header is the printer id, access, ONLINE or LOCKED, and the print count. Two rings show paper (sheets and percent) and toner (percent, COLOUR or B/W). Tiles: paper, toner, lock or unlock with the code field, supply stash, history, issuers, and pick up. The target **Printer Terminal** opens this laptop on Print while `Config.Nui.Terminal` is true and the laptop is enabled. When `Config.Nui.Panels` is true there is no Supply Stash target; the stash stays in this app. When Panels is false, the ox_target Supply Stash option stays. |
| Issue Journal | Admins (`nevera_documents.admin`), read only. Rows that still need an admin. |
| Settings | Everyone, on this computer only. Saved in the client KVP `nevera_documents_laptop_ui`: accent colour (presets and a HEX field), laptop size 70/80/90/100/110 %, RGB lighting (on by default, follows the accent), lighting intensity 0–100 % (default 90), and background blur (off by default). Reset restores orange, 100 %, RGB on, 90 % and blur off. Blur uses `backdrop-filter` on the game behind the laptop and costs FPS. These settings do not change the server or other players. |

The top bar shows the server name, a FeniX mark, `FIVEM`, `by FeniX`, the player count, and the clock. There is no N logo. `Config.Nui.ServerName` is the laptop name. When it is empty, the laptop uses `Config.ServerName.text` (the same words as on the cards). When both are empty, the name box is hidden. It never shows "My Server".

`Config.Laptop.categoryOrder` is the category order in the laptop Print list and in the terminal wizard; any category id that is not in the list is shown after those.

Each row in `Config.CardCategories` has `enabled`. Leave it out, or set it to true, and the category stays on. Set it to false and that category is hidden in Print, in the Price List and on the laptop print list. The server also refuses a new print, including Stamp, for every template in that category (`Cards.CanIssue` is false). `a5` and `a4` are in the same list: false hides the A5 and A4 choices and the server refuses those prints. A card that was already issued still opens in Show, in Document Registry and at the duplicate desk.

`issuerJob` on a card is one job name, or a list such as `{ 'ambulance', 'police' }`. A single name works as before. A list means the boss of any of those jobs, or an issuer that boss appointed, may print the card while on duty. In the Issuers app that boss still appoints issuers for their own job, and those issuers can print every card that lists their job. The Price List, Print and the recent cards on laptop Home use the same list. Health insurance is set to ambulance and police.

`Config.AdminIssueAll`, when true, lets `nevera_documents.admin` see and print every card in an enabled category. A category with `enabled = false` stays closed, for an admin too. A job or access card still needs the recipient to have that job. An admin is not exempt from that check.

## In-game Guide

The laptop has a Guide app directly under Home. Everyone who can open the laptop sees it. `Config.Laptop.guide = false` hides it. The left side lists roles. A role the player does not have is grey, and can still be read. The right side is the steps. Open jumps to that app when the step has one. The line at the top is the roles the server found for that player.

## Before printing

On the laptop Print form and on the printer terminal, a checklist sits between the fields and Print. The server builds each row. The screen only draws it. Print stays off while any row fails, for an admin too. Changing the recipient or pressing Refresh asks the server again. The server still checks the same rules when the print actually runs.

`/closedoc` closes a card that stayed on screen and releases NUI focus. ESC and Backspace do the same while the card is showing. A card in the corner does not take the mouse. The enlarged card takes the keyboard only.

`Bridge.GetOfflineJob(cid)` reads the job of a character who is not online. QBCore and Qbox use `players.job`. ESX uses `users.job`. It never throws. Job cards use it, with a 60 second cache, when the holder is offline.

`Config.FallbackIssuers` lets the boss, or an appointed issuer, of a job in `jobs` print a card while on duty. `onlyWhenNoneOnline` true allows that only while nobody who has the card's own `issuerJob` is on duty. The server checks online players and keeps that answer for 30 seconds. This does not cover `adminOnly` cards (VIP and Donator), membership cards, job cards or the job-manager card. When the usual issuer is off duty, the print form says so. If they come on duty before the print, the server refuses with "Someone from this card's job is on duty."

## Membership cards

`Config.Memberships.party.list` is **empty** in the download and `gang.enabled` is **false**. Add your parties, and turn gangs on if you want gang cards.

Print has two categories instead of one Membership list. **Political parties** (`party`) is for an admin and for a leader in `Config.Memberships.party.list`. **Gangs** (`gang`) is for an admin and for a gang boss (`PlayerData.gang.isboss`), and only while `Config.Memberships.gang.enabled` is true. Each category shows its own count. A new party is one row in that list: `id`, `label`, and `leaders` (citizenids). The `label` is only the name in the menu. It is not printed. At the printer the issuer types a short name, 2 to 8 letters or digits, no spaces (for example HDZ). Croatian letters are allowed. The laptop shows it in capitals in the black box as it is typed. The server checks the same rules and stores that short name on the card. The last short name for that party is kept in `nevera_documents_orgs.label`, so the next card starts with it and the issuer can change it. Until one is saved, the black box in Organisation and on a new print stays empty. `bk_politicalsystem` is not used. The leader adds members in the laptop app **Organisation**, on the Political parties tab (nearest player or a server id, plus a function such as President or Member). A party card can be issued only to someone in that member list. An admin (`nevera_documents.admin`) can manage every party on the list. The Gangs tab has no member list.

Gangs stay off while `Config.Memberships.gang.enabled` is false. Set it to true and a gang boss (`PlayerData.gang.isboss`) sees only their own gang and can issue the card to someone with the same `gang.name`. An admin sees every party on the list and every gang in `QBCore.Shared.Gangs` except `none`, and can issue to a member of that gang. The name on the card is only the QBCore gang label (Ballas, Cartel, Families, The Lost MC, Triads, Vagos), not the internal id. The form has no field for that name, and the server writes the label itself. The function printed on a gang card starts as that person's rank. The script only reads the gang. It never changes it.

When `Config.Memberships.gang.lockColors` is true, a gang colour comes only from `Config.Memberships.gang.colors`. Each gang has `primary` and `secondary`. A lone `'#HEX'` string still works and is the primary colour. The card tint is the primary colour. A primary whose brightness is under 15% is drawn as a dark tint, so black stays dark grey or black instead of turning light grey. The gang name in the black box uses the secondary colour when that colour is lighter than 55%, and white otherwise. Ballas is `#8466E2` / `#43396F`, Cartel `#000000` / `#D6B563`, Families `#72CC72` / `#396639`, The Lost MC `#000000` / `#F0F0F0`, Triads `#E03232` / `#701919`, Vagos `#F0C850` / `#7E6B29`. The Gangs tab and Print → Gangs show both squares and the words Official gang colour. The HEX field and Save colour stay hidden. The function on a gang card is the QBCore rank and cannot be typed. The server ignores any colour the client sends, and the save callback returns locked. A gang that is not in the list uses `defaultColor` (grey). **Using your own gangs:** add every gang from your `QBCore.Shared.Gangs` to `gang.colors`, with the same key as the gang name, for example `mygang = { primary = '#1E88E5', secondary = '#0D47A1' }`. Pick colours that pass the colour rule below.

`party_card` and `gang_card` are the cards that can be printed. `membership_card` stays in the config with `hidden = true` so a card that was already issued still opens in Show, Document Registry and at the duplicate desk. It is not in the print menu. The server refuses a print when the organisation type does not match the card (`party` or `gang`).

A party colour and a job colour cannot match, or sit too close to, another organisation. The check covers the primary and the secondary of every gang, every other party and every other job. Too close means the sum of the absolute red, green and blue differences is under 60. The server answers `color_taken` and the laptop says "This colour is already used by another organisation".

`official_vip_card` and `official_donator_card` are `adminOnly`. Only `nevera_documents.admin` can issue them. A politician job is not enough.

The leader sets the organisation colour (presets or HEX). New cards start with that colour and the leader may change it for one card. The colour is stored on the card, so older cards keep their colour. The organisation name is drawn in the black box at the top right. The inventory icon stays the plain card item: ox_inventory has one image per item, so the tint is only on the shown card.

Show, the laptop previews, My Documents, the registry and the print preview all use the same tint layer.

## Job cards

Every job that has no illustrated `access_*` card of its own can use two universal cards, tinted with the job colour: the silver **Worker card** (`job_worker_card`) and the gold **Manager card** (`job_manager_card`). Jobs that already have an `access_*` card (police, ambulance, mechanic and the rest) stay on the boss and Issuers system. Jobs in `exclude` get no universal card.

| Card | Who prints it | Who receives it |
|---|---|---|
| Manager card (gold) | An admin or a Job officer | The person who will manage that job |
| Worker card (silver) | The Job manager, for their own job. An admin picks the job from a list | Anyone who has that job | QBCore `isboss` does not make someone a Job manager unless `bossIsManager` is true.

| Role | How they get it | What they can do |
|---|---|---|
| Admin (`nevera_documents.admin`) | ACE | Every eligible job: colour, the manager card, worker cards, and Job officers |
| Job officer | An admin adds them in the laptop app **Jobs**, tab Officers | Issues the manager card for any eligible job. Does not issue worker cards and does not change the colour |
| Job manager | An admin or an officer prints the manager card for that person's current job | Their own job only: sets the colour and issues worker cards to people who have that job |
| Worker | Receives a worker card | Carries it and shows it |

The right is the row in the database (citizenid + license), not the item. A stolen or dropped manager card does not grant the right. Removing a manager deletes the row, revokes that serial, and writes an audit line. If a manager leaves the job, the row stays and the right pauses until they have that job again. An admin can remove them by hand.

Showing the card, or opening it in Document Registry, says **Not valid – no longer employed** when the holder no longer has that job. A manager card whose row was deleted shows as revoked.

Cards are printed at a printer (Print → Job cards). The Jobs app does not print. The name on the card is the QBCore job label. The function starts as the rank name and the manager may edit it (24 characters). The colour is stored per job in `nevera_documents_orgs` (`org_type = 'job'`). Saving it uses the same "colour already used" rule as a party: it cannot match or sit under 60 from a gang colour, another party or another job.

`Config.JobCards`:

| Key | Meaning |
|---|---|
| `enabled` | Turns the universal cards and the Jobs app on or off. `access_*` is unaffected |
| `bossIsManager` | `false` by default. `true` means a QBCore boss of that job has the same rights as a Job manager |
| `requireDuty` | The manager must be on duty to issue |
| `maxOfficers` | How many Job officers an admin may add |
| `maxManagersPerJob` | How many manager cards one job may have |
| `exclude` | Job names that never get a universal card (`unemployed`) |
| `defaultColor` | Colour used until someone saves one |
| `presets` | The colour squares in the Jobs app |
| `logos` | Optional logo per job on the Worker and Manager card. Key = job name, value = file in `html/img/joblogos/` |

### Job logos

Put a square `.png` or `.webp` in `html/img/joblogos/` (256×256 is enough, a transparent background works best). The file name may use letters, numbers, `_` and `-`. The extension must be **lowercase** (`.png`, not `.PNG`). Then add the job:

```lua
Config.JobCards.logos = {
    burgershot = 'burgershot.png',
}
```

Restart the resource. A job that is not listed, or whose file is missing, keeps the default icon. A missing file prints one warning in the server console.

### Department and access level

Job access cards (`access_*`) have three server-filled fields. **Position** is the recipient's job grade and cannot be typed. **Department** and **Access level** are picked from `Config.JobCardOptions`. `default` is used for every job that is not listed. The server refuses a value that is not in the list.

```lua
Config.JobCardOptions = {
    default = {
        departments  = { 'General' },
        accessLevels = { { value = '1', label = 'Basic' }, { value = '2', label = 'Standard' },
                         { value = '3', label = 'Extended' }, { value = '4', label = 'High' },
                         { value = '5', label = 'Command' } },
    },
    police = {
        departments  = { 'Patrol', 'Traffic', 'Criminal Investigation', 'SWAT', 'Command' },
    },
}
```

## Passport

`personal_passport` is a personal document, issued by the same police desk path as the ID card. It uses the same inventory item as every other official card (`Config.CardItem`, `document_business_card`). There is no separate passport item. The art is an open booklet, 1536×1024, not the 420×236 card.

The name, nationality, date of birth and sex come from the character. An empty nationality falls back to `Config.Passport.nationality`. Sex is M or F. The issuer types the place of birth (20 characters) unless `Config.Passport.birthplace` is a fixed string. Issue date, expiry and the serial are written by the server. The two MRZ lines are computed on the server after the serial exists (ICAO 9303 check digits, weights 7-3-1). Č Ć Đ Š Ž become C C D S Z. A duplicate gets a new serial and a new MRZ for that serial. The rest of the data stays.

`color = false` keeps the orange booklet. A `#RRGGBB` value tints `passport_tint.png` the same way a membership or job card is tinted. Show, Open, the laptop and the print preview all use the booklet ratio. The corner Show scales the whole booklet. E enlarges it and keeps it inside the screen.

The passport has the same protection as the ID: a database row, a journal line, an audit line, photo hologram, the official seal, Report Lost, the duplicate desk, Document Registry and the status history. Statuses are active, lost, stolen, revoked, replaced and expired. A changed field shows as a forgery. A valid Show shows the VERIFIED chip.

`Config.Passport`:

| Key | Meaning |
|---|---|
| `enabled` | Shows the passport in Print. `false` hides it |
| `color` | `false` keeps the orange art. `'#2F6FE0'` tints the mask |
| `countryCode` | Three letters in the MRZ. Default `SAN` |
| `nationality` | Used when the character has no nationality |
| `birthplace` | `false` means the issuer types it. A string is fixed for everyone |
| `price` | Price at the printer |
| `validYears` | Years the passport stays valid (1–30). Expiry is the same calendar day, that many years later |

A flight script, for example at Cayo Perico, must be listed in `Config.ExportAllowlist`. The check is true only while that player carries their own active, unexpired, genuine passport:

```lua
if not exports.nevera_documents:HasValidPassport(source) then
    -- deny travel
end
```

## Pensioner card

`personal_pensioner_card` is a personal card. Police issue it (the boss or an appointed issuer, on duty), and `Config.AdminIssueAll` and `Config.FallbackIssuers` apply the same way as for the other personal cards. The price is free. The picture is `official_pensioner_card.png`.

The card ships with `hidden = true`, so it is not on the menu. To turn it on, set `hidden = false` and `requireTargetJob` to the buyer's pensioner job. Set `requireTargetJob` to `false` and anyone may receive the card. Otherwise the server refuses with "The recipient is not a pensioner."

There is no expiry. `validDays` is empty, the database stores `expires_at` as empty, and a check never calls the card expired. Document Registry shows the expiry as Lifetime. One active card per person, the same rule as the other personal cards.

The name comes from the recipient. Status and the expiry word are written by the server in the server language at the moment of printing (`pensioner_status` and `valid_lifetime`). The issuer does not type them, and a value sent by the client is ignored. The serial is the usual automatic number. Show, the hologram, Report Lost, the duplicate desk and Document Registry work as they do for the ID card. The positions live in `Config.CardTemplateLayout.personal_pensioner_card`.

## Exports

Server: `GetDocument(serial)` returns the public row. `IsDocumentValid(serial)` returns `true` or `false` (active and not expired). `HasValidDocument(src, template)` returns `true, serial` only when that player carries their own active, unexpired, genuine card of that template, otherwise `false`. `HasValidPassport(src)` is the same check for `personal_passport` and returns `true` or `false`. `GetDocumentsByCitizen(cid)`, `GetFirstIdDesk()`.
Client: `usePrinter`, `viewDocument`

Server exports only answer resources listed in `Config.ExportAllowlist`. The default is `{ 'Nevera_Court' }`. Add the other resources that may read documents, for example your MDT.

## Config highlights

| Key | What it does |
|---|---|
| `Config.CardTemplates` / `CardTemplateLayout` / `CardLayouts` | Cards, fields, price, validity, issuer job, positions |
| `Config.ServerName` | Server name on every card (text, font, colour, effect) |
| `Config.PhotoStudio` | Studio photo, camera, light, accessory rules |
| `Config.PhotoHologram` | Hologram on the photo, size, optional seal shine |
| `Config.FirstIdDesk` | Police station NPC for the first ID card |
| `Config.DuplicateDesk` | Duplicate desk: price, limits, locations |
| `Config.ShowCard` / `Config.QuickShow` | Show distance, cooldown, auto close, commands. `position` (`corner` or `center`), `cornerAnchor`, `cornerOffset` (vh), `cornerWidth` (vh), `expandedSize` (E enlarge, percent of screen width), `allowPlayerChoice` (Settings: Shown documents and Corner position), `expandKey`, `cornerSeconds`, `expandedMaxSeconds`. Bottom anchors can overlap the minimap or the speedometer |
| `Config.Verify` | Jobs that may check cards, on duty, distance. Default `{ 'police' }`: add your sheriff and court jobs |
| `Config.SerialFormat` | Card serial, default `'DOC%06d'` → DOC000001 |
| `Config.Memberships` | Parties (list is empty by default), gangs (off by default) and gang colours |
| `Config.JobCards` / `Config.JobCardOptions` | Universal job cards, job logos, Department and Access level lists |
| `Config.Limits` | Prints and cards per hour |
| `Config.BadgeWallet` | Police units, ranks, badges and wallets |
| `Config.Currency` | Money symbol and position |
| `Config.Locale` | `en`, `hr`, `de`, `es`, `fr` |
| `Config.Debug` | `Enabled` (debug prints) and `AllowSelfTarget` (test only). **Keep both `false` live.** When `AllowSelfTarget` is true, an admin (`nevera_documents.admin`) can run `/docs_test_verify`, `/docs_test_show` and `/docs_test_history` on themselves. Those commands are not registered when the flag is false. |
| `Config.Nui.Terminal` | `true` replaces the old printer target list with one **Printer Terminal** option. With the laptop enabled, that option opens the laptop on Print. With the laptop off, it opens the terminal window. `false` keeps the classic ox_target menus. Default `true`. |
| `Config.Nui.Panels` | `true` uses the NUI panel for document check, show, report, history and journal, and hides the Supply Stash target (the stash stays in the laptop Printer app). `false` keeps the classic ox_lib menus and the Supply Stash target. Default `true`. |
| `Config.Nui.ServerName` | Laptop top bar only. Default `''`. Empty uses `Config.ServerName.text`. Both empty hides the box. A long name is cut with `…`. This does not change the card text. |
| `Config.ServerName.text` | Words drawn on every card, and the laptop top bar when `Config.Nui.ServerName` is empty. |
| `Config.Laptop` | `enabled`, item `documents_laptop`, optional `command` (`''` = no command), `guide`, `expiringDays` (Home, default 30, range 1–365). |

## Version check

On start the server asks GitHub once whether this copy is the latest release. Turn it off with `set nevera_documents_versioncheck 0`.

## Roadmap (free updates)

- **1.1.0 — Document Creator:** write contracts, invoices, police reports, medical certificates and vehicle inspections in the laptop and print them on A4/A5 with a serial number, signature and stamp
- **1.2.0 — Developer API:** issue and revoke documents from other scripts
- **1.3.0 — Card Designer:** move fields, fonts and colours in the laptop

Updates are free for every buyer. No dates: each update comes when it is finished and tested.

## Known limits

- If the server stops in the exact millisecond between taking the money and writing the amount, or between giving the item and marking it given, an admin may need to fix that one issue with `/printer_journal`.
- A duplicate keeps the original expiry. There is no renewal desk in 1.0.0.

## What is open in the escrowed resource

**Open:** `config.lua`, `locales/`, `sql/`, `html/`, `install/`, `bridge/`, `shared/enums.lua`
**Encrypted:** `server/`, `client/`, the rest of `shared/`

## License

Paid resource, one server per purchase. No resale, sharing or redistribution. See [`LICENSE`](LICENSE).

## Changelog

See [`CHANGELOG.md`](CHANGELOG.md).

---

**by FeniX — NEVERA DEVELOPMENT**
