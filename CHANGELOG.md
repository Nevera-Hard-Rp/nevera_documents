# Changelog

## 1.0.0 — 2026-12-07 — First public release

**Printers**
- Placeable printers in three sizes with paper, toner, a lock code and job or public access
- A4, A5 and business-card prints, black and white or colour
- Supply stash, status and print history per printer
- Pick up gives everything back: loaded paper as full packs plus one partial pack, loaded toner as a cartridge with its level

**Compatibility**
- QBCore, Qbox and ESX (ESX with ox_inventory; driving licence from `esx_license`)
- Inventory found automatically: ox_inventory (NextGen UI supported), qb-inventory, ps-inventory
- Target found automatically: ox_target, qb-target
- Green-screen studio photo with `screencapture` (recommended)

**Laptop (`documents_laptop`)**
- Home, Print, Printer, My Documents, Document Registry, My Printers, Issuers, Organisation, Jobs, Price List, Issue Journal, Guide and Settings
- Print with a card gallery, a live preview, a summary and a "Before printing" checklist
- Refusal messages say what is wrong and what to do
- Settings (accent, size, RGB lighting, blur) are stored on the player's computer only

**Official cards**
- Personal documents, official accreditations, business, insurance, access passes and job cards
- Bound to the real character, in-game studio photo, serial number (`DOC000001`) in a central registry
- Passport with a real ICAO MRZ. Pensioner card (hidden until you set your pensioner job)
- Weapon licences that set `licences.weapon` and `licences.weapon_carry`
- Job access cards: Position is the recipient's rank, Department and Access level come from `Config.JobCardOptions`
- Police badge wallets for LSPD and BCSO, SAHP and SWAT as optional sets

**Parties, gangs and job cards**
- Political parties and gangs as two categories, with their own colours. Gangs off by default
- Universal job cards for every job without its own `access_*` card: a gold **Manager card** and a silver **Worker card** in the job colour
- Optional job logo on the universal cards (`Config.JobCards.logos`)
- Job officers, Job managers and the Jobs app

**Registry and safety**
- Statuses: active, lost, stolen, revoked, revoked (left the job), replaced, with full history
- Police check with forgery detection and the printer trace
- Duplicate desk and first ID desk
- Issue journal and recovery after a crash
- Hourly limits, in-game admin alerts, Discord webhooks, admin audit with a reason
- Version check on start

**Download defaults**
- Standard QBCore job names, `Config.Verify.jobs = { 'police' }`
- `$` before the amount, empty server name, empty party list
- `AllowSelfTarget = false`, gangs off
