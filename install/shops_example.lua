-- NEVERA Documents — shop example (ox_inventory/data/shops.lua)
--
-- NEVERA Documents does NOT include its own shop.
-- You decide where printers, paper and toner are sold and you set every price.
-- Add the items below to any shop you already have (ox_inventory shops.lua,
-- your own shop script, a job shop, a black market...).
--
-- All prices below are 0 on purpose. SET YOUR OWN PRICES before you use this.

OfficeSupplies = {
    name = 'Office Supplies',
    -- groups = { police = 0 },          -- optional: only some jobs may buy
    blip = { id = 521, colour = 47, scale = 0.7 },
    inventory = {
        { name = 'printer_small',      price = 0 },
        { name = 'printer_medium',     price = 0 },
        { name = 'printer_large',      price = 0 },
        { name = 'paper_a4',           price = 0 },
        { name = 'toner_small_bw',     price = 0 },
        { name = 'toner_small_color',  price = 0 },
        { name = 'toner_medium_bw',    price = 0 },
        { name = 'toner_medium_color', price = 0 },
        { name = 'toner_large_bw',     price = 0 },
        { name = 'toner_large_color',  price = 0 },
    },
    locations = {
        vec3(0.0, 0.0, 0.0),             -- your shop coords
    },
    targets = {
        -- { loc = vec3(0.0, 0.0, 0.0), length = 0.6, width = 0.6, heading = 0.0, minZ = 0.0, maxZ = 0.0, distance = 2.0 },
    },
},

-- Do NOT sell these in shops. They are created by the script:
-- document_business_card, document_medium, printed_a4 (and Nevera_Court's document_a4).
