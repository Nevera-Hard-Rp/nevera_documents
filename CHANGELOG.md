# Changelog

## 1.0.0 — 2026-12-02 — First public release

- Placeable printers with paper, toner, a lock code and job or public access
- A4, A5 and business-card prints, black and white or colour
- Official cards, serial numbers and a photo registry
- Studio photograph, with a gameplay photo as the fallback
- Verify for police, including plain paper that is not treated as a forgery
- Document status and history
- Police badge wallet
- Show a card from the inventory, a target, a key or a command
- Duplicate desk: new serial, old serial replaced, same photo and same expiry
- Weapon cards: police-only `personal_weaponlicense` sets `licences.weapon`, `weapons_carry_license` sets `licences.weapon_carry`. Ammunation does not sell the licence. `/printer_fixlicences` rebuilds the flags from the registry
- Weapon category and type are chosen from server lists. On `personal_weaponlicense` the licence number row prints the card serial. An older card keeps its saved licence number when that text is still on the card
- Issue journal and recovery after a crash, including fractional toner
- Discord webhooks for cards, prints and alerts
- Version check on start
