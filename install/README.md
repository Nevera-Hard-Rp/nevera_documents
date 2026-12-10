# NEVERA Documents — Install Guide

Advanced Printers, ID & Document System for FiveM.

Version 1.0.0. QB, Qbox and ESX are detected inside the resource. No extra bridge resource.

## 1. Database
SQL runs by itself. On start, `server/sv_migrate.lua` applies these files once and records them in `nevera_migrations`:

```
sql/migrations/001_init.sql
sql/migrations/002_columns.sql
sql/migrations/003_owner_fix.sql
sql/migrations/004_admin_audit.sql
sql/migrations/005_audit_cid.sql
sql/migrations/006_documents.sql
sql/migrations/007_photos.sql
sql/migrations/008_desk_printer.sql
sql/migrations/009_issuers.sql
sql/migrations/010_trace.sql
sql/migrations/011_document_history.sql
sql/migrations/012_rename.sql
sql/migrations/013_issue_journal.sql
sql/migrations/014_duplicate_journal.sql
sql/migrations/015_release.sql
sql/migrations/016_orgs.sql
sql/migrations/017_jobcards.sql
sql/migrations/018_history_jobofficer.sql
```

Do not import `sql/nevera_documents.sql` by hand on a server that already runs this resource. That file is the old full dump. Migrations are the source of truth.

## 2. Items
- **ox_inventory:** open `ox_inventory/data/items.lua` and paste the lines from `install/items_ox_inventory.lua`.
- **qb-inventory / ps-inventory:** open `qb-core/shared/items.lua` and paste the lines from `install/items_qb.lua`.

Restart the whole server after any items change. Do not paste `document_a4`. That item belongs to Nevera_Court.

## 3. Item images
Copy the `.png` files from `install/images/` into your inventory's image folder:

```
ox_inventory/web/images/        (ox_inventory)
qb-inventory/html/images/       (qb-inventory)
ps-inventory/html/images/       (ps-inventory)
```

**Required filenames:**

```
printer_small.png
printer_medium.png
printer_large.png
paper_a4.png
toner_small_bw.png
toner_small_color.png
toner_medium_bw.png
toner_medium_color.png
toner_large_bw.png
toner_large_color.png
business_document_card.png
document_medium.png
printed_a4.png
documents_laptop.png
```

Do not copy `document_a4.png` over the Court image. `document_a4` belongs to Nevera_Court. Printer A4 uses `printed_a4.png`.

Do not copy `html/img/cards/*.png` into `ox_inventory/web/images/`. A printed card sets `metadata.imageurl` to `nui://nevera_documents/html/img/cards/<file>.png`. Stock ox_inventory and NextGen both read `imageurl` first, so the inventory icon is the card art. The PNGs stay in this resource (`fxmanifest` `files`).

## 4. Shop
The resource has no shop and sets no prices. Add the supplies to your own shop. `install/shops_example.lua` lists every item with price `0`: set your own prices. Do not sell `document_business_card`, `document_medium` or `printed_a4`.

## 5. server.cfg
Start these **before** nevera_documents:

```
ensure oxmysql
ensure ox_lib
ensure ox_inventory       # or qb-inventory / ps-inventory
ensure ox_target          # or qb-target
ensure screencapture      # recommended, green-screen studio photo
ensure nevera_documents
```

`screencapture`: https://github.com/itschip/screencapture — without it the card photo is the game's plain headshot.

## 6. Locale
Supported languages: English (`en`), Croatian (`hr`), German (`de`), Spanish (`es`), French (`fr`).

```lua
Config.Locale = 'en' -- 'en', 'hr', 'de', 'es', 'fr'
```

## 7. Config keys
`Config.Debug.Enabled` and `Config.Debug.AllowSelfTarget` must stay `false` on a live server.

| Key | Role |
|---|---|
| `Config.SheetsPerPack` | Sheets in one `paper_a4` pack (50). Load and pickup use whole packs only. |
| `Config.InteractDist` | Max metres for every printer action, including stash moves (3.0). |
| `Config.PlaceMaxDist` | Max metres from the player to the placement point (8.0). |
| `Config.SpawnDist` / `Config.DespawnDist` | Prop appears under 50 m and disappears over 60 m. |
| `Config.CodeMaxFails` / `Config.CodeFailWindow` / `Config.CodeLockout` | Wrong codes before lockout, the window in seconds, and the lockout length. |
| `Config.AllowedDomains` | Image hosts. See section 8. |
| `Config.TonerUsage` | Toner spent per format, separate for black & white and colour. |
| `Config.Printers.*.stashSlots` / `stashWeight` | Shared supply stash size for that printer. |
| `Config.PlacementZMin` / `PlacementZMax` / `PlacementZSpeed` | Height arrows on the large printer only. |
| `Config.CardCategories` / `Config.CardTemplates` | Official card menu. Positions are fractions of the 420×236 image. |
| `Config.CardPayAccount` | `bank` or `cash`. The server charges this. The client does not send a price. |
| `Config.SerialFormat` | Serial written after insert, default `DOC%06d`. |
| `Config.CardItem` | Inventory item for every card, including free-image cards (`document_business_card`). |
| `Config.CardImagePath` / `Config.CardDisplayWidth` | Template PNGs and the on-screen width (840). |
| `Config.ServerName` / `Config.ServerNameFonts` | Server name drawn in the empty box on every card. |

There is no `Config.PublicPrinters`. Place printers in game with the item.

## Server name on cards
Every card image has an empty box at the top left. The game prints `Config.ServerName` there. The name is not translated. One function, `paintServerName` in `html/js/app.js`, draws it on the card and will draw the Live Preview later.

Text is set with `textContent`. The font must be one of `Config.ServerNameFonts` and must have a file in `html/fonts/` (Montserrat, Roboto, Oswald, Bebas Neue). An unknown font uses the first name in that list. No font is loaded from the internet. `color` and `effectColor` must be `#RRGGBB`. `effect` is only `none`, `shadow`, `outline` or `glow`. The name is trimmed to 24 characters and shrinks to one line inside the box.

A single card may override `color`, `effect` and `box` in `Config.CardTemplateLayout[id].serverName`. The default box stays until a measured box is filled in.

```lua
Config.ServerName = {
    text        = '',           -- your server name. Empty in the download
    color       = '#FFFFFF',
    font        = 'Montserrat',
    size        = 0.045,
    bold        = true,
    uppercase   = true,
    effect      = 'glow',
    effectColor = '#FF7A1A',
    box         = { x = 0.05, y = 0.045, w = 0.42, h = 0.10 },
}
Config.ServerNameFonts = { 'Montserrat', 'Roboto', 'Oswald', 'Bebas Neue' }
```

## 8. Allowed image domains
Only a direct image link is accepted: `.png`, `.jpg`, `.jpeg`, `.webp`, `.gif`.

Allowed hosts: `i.ibb.co` and `fivemanage.com` (subdomains count, for example `r2.fivemanage.com`).

Discord and Imgur are not allowed. A page link such as `https://ibb.co/album/...` is rejected. Use the image address, for example `https://i.ibb.co/..../image.png` (right-click the image, copy image address).

## 9. Admin commands
Lock, unlock, job and public need a reason (3–255 characters). The reason is written to the admin audit table.

```
/printer_lock   [id] [code] [reason]
/printer_unlock [id] [reason]
/printer_job    [id] [job] [reason]
/printer_public [id] [reason]
/printer_cardpreview [templateId]
```

`/printer_cardpreview` does not change the database and does not need a reason. It opens the template with sample text (Ime, Prezime, serial `NR000000`, today's date) so x/y can be tuned. It still requires the admin ACE.

## 10. ACE
```
add_ace group.admin nevera_documents.admin allow
```

## 11. Official cards
The Card format opens a submenu. **Free image (URL)** is the old print. **Official card** is shown only when the server returns at least one category this player may issue.

Who may issue is `Cards.CanIssue`: the player must have the template `issuerJob` and be a boss (`isboss` or the highest grade of that job), or be one of the appointed issuers. Universal job cards (Worker and Manager) use Job officers and Job managers instead: see the main README, section Job cards. Categories, layouts and templates are in `config.lua`. A template whose PNG is missing from `html/img/cards/` is hidden and cannot be printed. With `Config.Debug.Enabled` the server prints that list. See `html/img/cards/README.txt`.

An official card spends 1 sheet and colour toner (the business-card colour cost). The price comes from the template. Money is taken from `Config.CardPayAccount`. A full inventory or too little money stops the print before paper or money is spent. If the item cannot be given, money, paper and toner are returned.

Each card is a row in `nevera_documents_documents` (migration 006) with a serial. The item metadata carries `template`. Old business cards without `template` still open as an image. Expired cards show a red stamp.

## 12. Job cards, logos and lists
- `Config.JobCards` — universal Worker (silver) and Manager (gold) cards for any job without an `access_*` card
- `Config.JobCards.logos` — optional logo per job, files in `html/img/joblogos/`, lowercase `.png` or `.webp`
- `Config.JobCardOptions` — Department and Access level lists on job access cards
- `Config.Verify.jobs` — default `{ 'police' }`. Add your sheriff and court jobs

## 13. Read-only document exports
Server only. The caller must be on `Config.ExportAllowlist` (default `Nevera_Court`). Any other resource gets `nil`. The first refusal for that resource is printed once. There is no photo, no printer trace and no issuer license in the result.

```lua
local row = exports.nevera_documents:GetDocument(serial)
local rows = exports.nevera_documents:GetDocumentsByCitizen(citizenid) -- last 50
local ok = exports.nevera_documents:IsDocumentValid(serial) -- true or false
local carried, serial = exports.nevera_documents:HasValidDocument(source, 'personal_passport')
local hasPassport = exports.nevera_documents:HasValidPassport(source)
```

Each row is a plain table: `serial`, `template`, `holder_cid`, `status`, `issued_at`, `expires_at`, `valid`. `valid` is true only when the status is `active` and the card is not past `expires_at`. A missing serial makes `GetDocument` return `nil` and `IsDocumentValid` return `false`. `HasValidDocument` is true only when that player is carrying their own active, unexpired, genuine copy. These exports do not change a document.
