-- Developed by FeniX — NEVERA DEVELOPMENT

Config = {}

-- ══════════════════════════════════════════
-- LOCALE
-- ══════════════════════════════════════════
Config.Locale = 'en' -- 'en', 'hr', 'de', 'es', 'fr'

-- ══════════════════════════════════════════
-- PRINTER TYPES
-- stashSlots: one stack each of paper, B/W toner and colour toner.
-- stashWeight fits a spare load: 2x the paper that fills maxPaper, plus 2 of each toner.
-- ══════════════════════════════════════════
Config.Printers = {
    small = {
        item        = 'printer_small',
        model       = 'prop_printer_01',
        maxPaper    = 50,
        maxToner    = 100,
        speed       = 3.0,    -- seconds per page
        stashSlots  = 3,
        stashWeight = 6700,   -- 2 paper packs + 2 B/W + 2 colour
    },
    medium = {
        item        = 'printer_medium',
        model       = 'v_res_printer',
        maxPaper    = 200,
        maxToner    = 100,
        speed       = 1.5,
        stashSlots  = 3,
        stashWeight = 23400,  -- 8 paper packs + 2 B/W + 2 colour
    },
    large = {
        item        = 'printer_large',
        model       = 'v_med_cor_photocopy',
        maxPaper    = 500,
        maxToner    = 100,
        speed       = 0.8,
        stashSlots  = 3,
        stashWeight = 56000,  -- 20 paper packs + 2 B/W + 2 colour
    },
}

-- ══════════════════════════════════════════
-- LOW STOCK WARNINGS
-- ══════════════════════════════════════════
Config.TonerWarningPct  = 20   -- notify when toner drops below this %
Config.PaperWarningAmt  = 10   -- notify when paper drops below this count

-- ══════════════════════════════════════════
-- LOCK SYSTEM
-- ══════════════════════════════════════════
Config.LockCodeLen = 4

-- Enabled false keeps F8 quiet. AllowSelfTarget false: the issuer is not a valid recipient.
-- Turn AllowSelfTarget on only on a test server.
Config.Debug           = { Enabled = false, AllowSelfTarget = false }
Config.SheetsPerPack   = 50      -- sheets in one paper_a4 pack
Config.InteractDist    = 3.0     -- max player–printer distance for every action (server checks)
Config.PlaceMaxDist    = 8.0     -- max distance from the ped to the placement point
Config.SpawnDist       = 50.0    -- prop spawns below this distance
Config.DespawnDist     = 60.0    -- prop despawns above this distance (hysteresis)
Config.CodeMaxFails    = 3       -- wrong codes before lockout
Config.CodeFailWindow  = 300     -- 5 min. 30 s was too short: the dialog takes 8-15 s per try
Config.CodeLockout     = 300     -- lockout seconds

-- ══════════════════════════════════════════
-- ALLOWED IMAGE DOMAINS (URL validation)
-- Discord CDN links expire (~24 h), so they are not allowed.
-- Subdomains are allowed automatically (for example r2.fivemanage.com).
-- ══════════════════════════════════════════
Config.AllowedDomains = {
    'i.ibb.co',
    'fivemanage.com',
}

-- ══════════════════════════════════════════
-- PLACEMENT SETTINGS
-- ══════════════════════════════════════════
Config.PlacementDist    = 2.5   -- meters in front of player
Config.PlacementRotStep = 5.0   -- degrees per scroll tick (was 15, now slower)
-- Large printer only. Arrows move the ghost up and down from the auto floor lift.
Config.PlacementZSpeed  = 0.25  -- metres per second while the arrow is held
Config.PlacementZMin    = -0.40
Config.PlacementZMax    = 1.50

-- ══════════════════════════════════════════
-- ITEM NAMES  (match ox_inventory items)
-- ══════════════════════════════════════════
Config.Items = {
    printer_small        = 'printer_small',
    printer_medium       = 'printer_medium',
    printer_large        = 'printer_large',
    paper                = 'paper_a4',
    toner_small_bw       = 'toner_small_bw',
    toner_small_color    = 'toner_small_color',
    toner_medium_bw      = 'toner_medium_bw',
    toner_medium_color   = 'toner_medium_color',
    toner_large_bw       = 'toner_large_bw',
    toner_large_color    = 'toner_large_color',
    doc_business         = 'document_business_card',
    doc_medium           = 'document_medium',
    doc_a4               = 'printed_a4',
}

-- ══════════════════════════════════════════
-- STASH WHITELIST
-- Supplies only. Toner for this printer size is added at check time
-- from Config.TonerForPrinter. Printed pages do not belong here.
-- ══════════════════════════════════════════
Config.StashAllowed = {
    Config.Items.paper,
}

-- ══════════════════════════════════════════
-- TONER → PRINTER size + color mapping
-- ══════════════════════════════════════════
Config.TonerForPrinter = {
    small  = { bw = 'toner_small_bw',  color = 'toner_small_color'  },
    medium = { bw = 'toner_medium_bw', color = 'toner_medium_color' },
    large  = { bw = 'toner_large_bw',  color = 'toner_large_color'  },
}

-- ══════════════════════════════════════════
-- TONER CONSUMPTION — color costs more
-- ══════════════════════════════════════════
Config.TonerUsage = {
    bw = {
        business_card = 0.3,
        medium        = 0.7,
        a4            = 1.2,
    },
    color = {
        business_card = 0.8,
        medium        = 1.5,
        a4            = 3.0,
    },
}

-- ══════════════════════════════════════════
-- OFFICIAL CARDS
-- Positions are fractions of the card image (0-1).
-- A template uses layout = '<name>' and may override one field.
-- issuerJob: the boss of that job. Z12 adds 2 appointed issuers.
-- image defaults to <id>.png. A missing file is hidden and cannot be printed.
-- Names shown to players live in locales (card_cat_* and card_tpl_*).
-- Not printer templates: tier_* (a separate pass resource gives those), access_security_card_01/02,
-- access_hotelcard, access_hotels_key, access_aquarium_pass, banking_*, donator_card, vip_card, lspd.
-- access_security_level_4..6 stay in the list and stay hidden until a png exists.
-- ══════════════════════════════════════════
Config.CardImagePath    = 'html/img/cards/'
Config.CardDisplayWidth = 840             -- px. Source art is 420x236, shown at 2x

-- Drawn in the empty box at the top of every card. Not translated.
-- A card may override color, effect and box in Config.CardTemplateLayout[id].serverName.
Config.ServerName = {
    text        = 'YOUR SERVER',     -- server name, no "RP" needed
    color       = '#1A1A1A',
    font        = 'Montserrat',    -- one of Config.ServerNameFonts
    size        = 0.06,            -- relative to card height
    bold        = true,
    uppercase   = true,
    effect      = 'shadow',        -- 'none' | 'shadow' | 'outline' | 'glow'
    effectColor = '#FF7A1A',
    box         = { x = 0.083, y = 0.071, w = 0.418, h = 0.078 },  -- same box on every card
}
Config.ServerNameFonts = { 'Montserrat', 'Roboto', 'Oswald', 'Bebas Neue' }
Config.CardPayAccount   = 'bank'          -- 'bank' | 'cash'
Config.SerialFormat     = 'NR%06d'
Config.CardItem         = 'document_business_card'
-- Bosses always issue their job's cards. This is how many extra employees a boss may appoint.
Config.MaxIssuersPerJob = 2
-- Free image on the Card menu. enabled false hides it. jobs nil = every job. jobs = { 'police' } limits it.
Config.FreeImage = { enabled = false, jobs = nil }  -- false: nobody sees Free image; enabled = true + jobs = { 'realestate' } limits it to those jobs

-- Symbol before the amount. Use position = 'after' to put it after the number.
Config.Currency = { symbol = '$', position = 'before' }

-- Who may check a document. The server decides; the client only shows the result.
Config.Verify = {
    jobs     = { 'police', 'sheriff' }, -- add your own police / court jobs here
    onDuty   = true,
    distance = 3.0,
}

-- Accepted prints in a rolling hour. Over the limit refuses with no charge.
Config.Limits = { perPlayerHour = 30, perPrinterHour = 60, cardsPerPlayerHour = 15 }
-- In-game warning for online admins. sound false stays silent. Webhook URLs are server convars, not here.
Config.AdminAlert = { enabled = true, sound = true, repeatRefused = 3 }
Config.CardTargetDist   = 3.0             -- metres from the issuer to the online recipient
Config.MaxPhotoBytes    = 120000          -- in-game photo data URI, bytes. Not stored on the item.
Config.CardPhotoZoom    = 1.0             -- portrait scale in the card box. Clamped to 0.9–1.4.

-- One-second studio shot on the recipient. No room, no prop, no teleport.
-- If screencapture and screenshot-basic are both stopped, the old headshot is used.
Config.PhotoStudio = {
    enabled = true,
    width   = 384,
    height  = 480,
    format  = 'webp',                     -- 'webp' or 'png'
    quality = 0.9,
    camera  = {
        distance   = 'auto', -- 'auto' fits the crop; a number overrides (0.6–3.0 m)
        fov        = 30.0,
        aimOffsetZ = 0.08,   -- metres, -0.6..0.6. Positive moves the aim up.
        offsetX    = 0.03,    -- metres, -0.4..0.4. Positive moves the subject right.
        crop       = { offsetX = 0.0, offsetY = 0.0, scale = 1.0 }, -- screen percent -30..30, scale 0.5..1.5
    },
    backdrop = { behind = 0.6 }, -- metres behind the head. Width and height follow the camera.
    chroma  = { key = 90, feather = 40 },
    light   = { range = 2.2, intensity = 4.0 }, -- front light. Lower intensity avoids glare on the face.
    -- auto = ask, remove for the shot, then put it back. refuse = no photo until they remove it. allow = stays on.
    rules   = { glasses = 'auto', hat = 'auto', mask = 'auto', earrings = 'auto', chain = 'auto' },
    -- Owners may set true per category to allow a photo URL. false = in-game photo only, no URL dialog.
    urlAllowed = { personal = false, official = false, access = false, business = false, insurance = false, job = false },
    frame   = { above = 0.16, below = 0.28 }, -- metres from SKEL_Head: margin over the crown, then the shoulder line
    debugRaw = false, -- true: F8 prints the crop box and the raw screenshot byte size
}

-- First ID when no police issuer is on duty.
-- The ped stands on this floor. A new character gets a waypoint to the same point (export GetFirstIdDesk).
-- example coords, change for your map
Config.FirstIdDesk = {
    enabled = true,
    coords  = vector4(437.73, -978.76, 30.69, 132.46), -- example coords, change for your map
    ped     = 's_m_y_cop_01',
    price   = 0,
}

Config.CardCategories = {
    { id = 'personal' },
    { id = 'official' },
    { id = 'business' },
    { id = 'insurance' },
    { id = 'access' },
    { id = 'job' },
}

-- Shared positions. official / access / business / job marks are temporary.
Config.CardLayouts = {
    personal = {
        fontSize = 0.034,
        color    = '#111111',
        photo    = { x = 0.056, y = 0.282, w = 0.206, h = 0.431 },
        fields = {
            { key = 'firstname', label = 'First name', type = 'text', max = 24, required = true, bold = true, x = 0.48, y = 0.41 },
            { key = 'lastname',  label = 'Last name',  type = 'text', max = 24, required = true, bold = true, x = 0.48, y = 0.48 },
            { key = 'citizenid', label = 'Citizen ID', type = 'text', max = 16, required = true, bold = true, x = 0.48, y = 0.692 },
        },
        auto = {
            issued  = { x = 0.48, y = 0.548 },
            expires = { x = 0.48, y = 0.619 },
            serial  = { x = 0.30, y = 0.86 },
        },
    },
    official = {
        fontSize = 0.028,
        color    = '#1a1a1a',
        fields = {
            { key = 'firstname', label = 'First name', type = 'text',   max = 24, required = true, x = 0.48, y = 0.36 },
            { key = 'lastname',  label = 'Last name',  type = 'text',   max = 24, required = true, x = 0.48, y = 0.44 },
            { key = 'rank',      label = 'Rank',       type = 'grades',               required = true, x = 0.48, y = 0.52 },
            { key = 'badge',     label = 'Badge',      type = 'text',   max = 12, required = true, x = 0.48, y = 0.60 },
        },
        auto = {
            expires = { x = 0.48, y = 0.70 },
            serial  = { x = 0.30, y = 0.86 },
        },
    },
    access = {
        fontSize = 0.028,
        color    = '#1a1a1a',
        fields = {
            { key = 'firstname', label = 'First name', type = 'text',   max = 24, required = true, x = 0.48, y = 0.40 },
            { key = 'lastname',  label = 'Last name',  type = 'text',   max = 24, required = true, x = 0.48, y = 0.48 },
            { key = 'rank',      label = 'Rank',       type = 'grades',               required = true, x = 0.48, y = 0.56 },
        },
        auto = {
            expires = { x = 0.48, y = 0.66 },
            serial  = { x = 0.30, y = 0.86 },
        },
    },
    business = {
        fontSize = 0.028,
        color    = '#1a1a1a',
        fields = {
            { key = 'firstname', label = 'First name', type = 'text', max = 24, required = true, x = 0.48, y = 0.40 },
            { key = 'lastname',  label = 'Last name',  type = 'text', max = 24, required = true, x = 0.48, y = 0.48 },
            { key = 'company',   label = 'Company',    type = 'text', max = 32, required = true, x = 0.48, y = 0.56 },
        },
        auto = {
            expires = { x = 0.48, y = 0.66 },
            serial  = { x = 0.30, y = 0.86 },
        },
    },
    job = {
        fontSize = 0.028,
        color    = '#1a1a1a',
        fields = {
            { key = 'firstname', label = 'First name', type = 'text',   max = 24, required = true, x = 0.48, y = 0.40 },
            { key = 'lastname',  label = 'Last name',  type = 'text',   max = 24, required = true, x = 0.48, y = 0.48 },
            { key = 'rank',      label = 'Rank',       type = 'grades',               required = true, x = 0.48, y = 0.56 },
            { key = 'badge',     label = 'Badge',      type = 'text',   max = 12, required = true, x = 0.48, y = 0.64 },
        },
        auto = {
            serial = { x = 0.30, y = 0.86 },
        },
    },
}

-- id is the png name without .png. Menu order is this list.
-- Field x/y on a template are a fallback. Config.CardTemplateLayout wins per key.
-- Date of issue, Issued on, Date of registration -> auto.issued.
-- Valid until -> auto.expires. The ID box is auto.serial, except access cards.
Config.CardTemplateOrder = {
    'personal_id_card', 'personal_identification', 'personal_driver_license',
    'personal_weaponlicense', 'weapons_carry_license', 'personal_pilot_license', 'personal_fishing_license',
    'personal_hunting_license', 'personal_taxi_license', 'personal_marijuana_grow_license', 'personal_marijuana_use_license',
    'official_lawyer_pass', 'official_prosecutor_pass', 'official_judge_pass', 'official_supreme_court_pass',
    'official_court_pass', 'official_ems_badge', 'official_police_badge', 'official_president_card',
    'official_press_card', 'official_bodyguard_card', 'official_vip_card', 'official_donator_card', 'official_certificate',
    'business_permit', 'business_craft_permit', 'business_card', 'business_document_card', 'business_blank_card',
    'car_insurance', 'car_registration', 'health_insurance', 'home_insurance',
    'access_propusnica_policija', 'access_propusnica_bolnica', 'access_jail_security_card',
    'access_security_level_1', 'access_security_level_2', 'access_security_level_3',
    'access_security_level_4', 'access_security_level_5', 'access_security_level_6',
    'access_drivingteacher', 'access_mechanic', 'access_vanillaunicorn', 'access_vineyardjob',
    'access_lspd', 'access_bcso', 'access_swat', 'access_traffic_police', 'access_judicial_police',
    'access_maritime_police', 'access_ems', 'access_court', 'access_realestate', 'access_taxi',
    'access_vehicle_inspection',
    'card_atj', 'card_parliament', 'card_stp',
    'card_lsc_harmony', 'card_lsc_lsia', 'card_beeker', 'card_bennys',
    'card_insertcoin', 'card_yellowjack', 'card_cyberbar', 'card_irishpub', 'card_splitsides',
    'card_limeys', 'card_tequilala', 'card_catcafe', 'card_hotdog',
    'card_cardealer', 'card_tow', 'card_itcomp', 'card_gruppe6', 'card_umirovljenik',
}

-- Police pick these. The category is printed on the card only. It does not limit the shop.
-- Change the lists for your server. Weapon type choices depend on the category.
Config.WeaponLicenceCategories = {
    { value = 'B', label = 'B - Handguns' },
    { value = 'C', label = 'C - Long guns' },
    { value = 'D', label = 'D - Hunting / sport' },
}
Config.WeaponTypes = {
    B = { 'Pistol', 'Revolver' },
    C = { 'Rifle', 'Shotgun' },
    D = { 'Hunting rifle', 'Sport' },
}

local function NvText(key, label, max, required)
    return { key = key, label = label, type = 'text', max = max or 24, required = required == true }
end

-- optionsKey is WeaponLicenceCategories or WeaponTypes.
-- dependsOn is the earlier field whose value picks the WeaponTypes row.
local function NvSelect(key, label, optionsKey, dependsOn)
    if type(key) ~= 'string' or not key:match('^[%w_]+$') then
        error('NvSelect key is not supported: ' .. tostring(key))
    end
    if optionsKey ~= 'WeaponLicenceCategories' and optionsKey ~= 'WeaponTypes' then
        error('NvSelect list is not supported: ' .. tostring(optionsKey))
    end
    if optionsKey == 'WeaponTypes' and (type(dependsOn) ~= 'string' or not dependsOn:match('^[%w_]+$')) then
        error('NvSelect weapon type needs a category field')
    end
    if optionsKey ~= 'WeaponTypes' and dependsOn ~= nil then
        error('NvSelect dependsOn is only for weapon types')
    end
    return {
        key = key, label = label, type = 'select', required = true,
        optionsKey = optionsKey, dependsOn = dependsOn,
    }
end

local function NvGrades(key, label)
    return { key = key, label = label, type = 'grades', required = true }
end

-- Identity comes from the selected online player. The issuer cannot type these.
-- source defaults to key. 'fullname' is firstname + space + lastname, stored under key.
local NV_TARGET_MAX = {
    firstname = 24, lastname = 24, citizenid = 16, birthdate = 16, fullname = 49,
    owner = 32, policyholder = 32, driver_class = 32, licence_class = 32,
}
local NV_TARGET_SOURCE = {
    firstname = true, lastname = true, citizenid = true, birthdate = true, fullname = true,
    licence_class = true,
}

local function NvTarget(key, label, source)
    source = source or key
    if type(key) ~= 'string' or not key:match('^[%w_]+$') then
        error('NvTarget key is not supported: ' .. tostring(key))
    end
    if not NV_TARGET_SOURCE[source] then
        error('NvTarget source is not supported: ' .. tostring(source))
    end
    local maxLen = NV_TARGET_MAX[key] or NV_TARGET_MAX[source]
    if source == 'fullname' then maxLen = NV_TARGET_MAX.fullname end
    return {
        key = key, label = label, type = 'text', max = maxLen, required = true,
        bind = 'target', source = source,
    }
end

local NvIssued = {}
local NvExpires = {}
local NvSerial = { {} }

Config.CardTemplates = {
    -- personal. Prices stay. issuerJob police. Adjust in this file.
    personal_id_card = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvTarget('citizenid', 'Citizen ID'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    personal_identification = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvTarget('citizenid', 'Citizen ID'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    personal_driver_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        requiresLicence = 'driver',
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvTarget('driver_class', 'Driver class', 'licence_class'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    personal_weaponlicense = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 200, validDays = 180,
        -- Active, unexpired card sets metadata.licences.weapon so the player can buy a weapon.
        grantsLicence = 'weapon',
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvSelect('category', 'Category', 'WeaponLicenceCategories'),
            NvSelect('weapon_type', 'Weapon type', 'WeaponTypes', 'category'),
            -- Printed from the card serial. The issuer does not type it.
            { key = 'license_no', label = 'License no.', fill = 'serial' },
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    weapons_carry_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 0, validDays = 365,
        -- Active, unexpired card sets metadata.licences.weapon_carry so the player may carry a weapon.
        grantsLicence = 'weapon_carry',
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvSelect('weapon_category', 'Weapon category', 'WeaponLicenceCategories'),
            NvSelect('weapon_type', 'Weapon type', 'WeaponTypes', 'weapon_category'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    personal_pilot_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 300, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('category', 'Category', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_fishing_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('category', 'Category', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_hunting_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('category', 'Category', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_taxi_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('company', 'Company', 32, true),
            NvText('plate', 'Registration', 10, true),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_marijuana_grow_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('category', 'Category', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_marijuana_use_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvTarget('citizenid', 'Citizen ID'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },

    -- official. Valid until is on the new art, so validDays is 365 until adjusted.
    official_lawyer_pass = {
        category = 'official', layout = 'official', issuerJob = 'doj', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('category', 'Category', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_prosecutor_pass = {
        category = 'official', layout = 'official', issuerJob = 'doj', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_judge_pass = {
        category = 'official', layout = 'official', issuerJob = 'doj', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_supreme_court_pass = {
        category = 'official', layout = 'official', issuerJob = 'doj', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('privileges', 'Privileges', 32, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_court_pass = {
        category = 'official', layout = 'official', issuerJob = 'doj', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_ems_badge = {
        category = 'official', layout = 'official', issuerJob = 'ambulance', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_police_badge = {
        category = 'official', layout = 'official', issuerJob = 'police', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvGrades('rank', 'Rank'),
            NvText('department', 'Department', 24, false),
            NvText('badge_no', 'Badge no.', 12, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_president_card = {
        category = 'official', layout = 'official', issuerJob = 'politician', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('government', 'Government', 24, false),
            NvText('term', 'Term', 24, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_press_card = {
        category = 'official', layout = 'official', issuerJob = 'reporter', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('organization', 'Organization', 32, false),
            NvText('license_no', 'License no.', 24, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_bodyguard_card = {
        category = 'official', layout = 'official', issuerJob = 'police', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('company', 'Company', 32, false),
            NvText('license_no', 'License no.', 24, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_vip_card = {
        category = 'official', layout = 'official', issuerJob = 'politician', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('access', 'Access', 24, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_donator_card = {
        category = 'official', layout = 'official', issuerJob = 'politician', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('donator_level', 'Donator level', 24, false),
            NvText('package', 'Package', 24, false),
            NvText('access', 'Access', 24, false),
            NvText('privileges', 'Privileges', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_certificate = {
        category = 'official', layout = 'official', issuerJob = 'police', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('certificate_no', 'Certificate no.', 24, false),
            NvText('issued_by', 'Issued by', 32, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },

    -- business. Existing permits keep price 100 and nadzornik.
    business_permit = {
        category = 'business', layout = 'business', issuerJob = 'nadzornik', price = 100, validDays = 365,
        fields = {
            NvText('business_name', 'Business name', 32, true),
            NvTarget('owner', 'Owner', 'fullname'),
            NvText('business_type', 'Business type', 24, false),
            NvText('registration_no', 'Registration no.', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    business_craft_permit = {
        category = 'business', layout = 'business', issuerJob = 'nadzornik', price = 100, validDays = 365,
        fields = {
            NvText('business_name', 'Business name', 32, true),
            NvTarget('owner', 'Owner', 'fullname'),
            NvText('craft_type', 'Craft type', 24, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    business_card = {
        category = 'business', layout = 'business', issuerJob = 'nadzornik', price = 0,
        fields = {
            NvTarget('firstname', 'Name', 'fullname'),
            NvText('company', 'Company', 32, true),
            NvText('position', 'Position', 24, false),
            NvText('phone', 'Phone', 20, false),
            NvText('email', 'Email', 48, false),
        },
        auto = { serial = NvSerial },
    },
    business_document_card = {
        category = 'business', layout = 'business', issuerJob = 'nadzornik', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name', 'fullname'),
            NvText('contact', 'Contact', 32, false),
            NvText('phone', 'Phone', 20, false),
            NvText('service', 'Service', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    business_blank_card = {
        category = 'business', layout = 'business', issuerJob = 'nadzornik', price = 0, photo = false,
        fields = {
            NvText('note', 'Text', 64, true),
        },
        auto = { serial = NvSerial },
    },

    -- insurance and vehicle. issuerJob is a stand-in.
    car_insurance = {
        category = 'insurance', layout = 'business', issuerJob = 'police', price = 0, validDays = 365,
        fields = {
            NvTarget('owner', 'Owner', 'fullname'),
            NvText('vehicle', 'Vehicle', 24, false),
            NvText('plate', 'Plate', 10, true),
            NvText('policy_no', 'Policy no.', 24, false),
            NvText('valid_from', 'Valid from', 16, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    car_registration = {
        category = 'insurance', layout = 'business', issuerJob = 'police', price = 0, validDays = 365,
        fields = {
            NvTarget('owner', 'Owner', 'fullname'),
            NvText('vehicle', 'Vehicle', 24, false),
            NvText('plate', 'Plate', 10, true),
            NvText('vin', 'VIN', 20, false),
            NvText('registration_no', 'Registration no.', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    health_insurance = {
        category = 'insurance', layout = 'business', issuerJob = 'ambulance', price = 0, validDays = 365,
        fields = {
            NvTarget('policyholder', 'Policyholder', 'fullname'),
            NvText('insurance_no', 'Insurance no.', 24, false),
            NvText('coverage', 'Coverage', 32, false),
            NvText('provider', 'Provider', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    home_insurance = {
        category = 'insurance', layout = 'business', issuerJob = 'police', price = 0, validDays = 365,
        fields = {
            NvTarget('policyholder', 'Policyholder', 'fullname'),
            NvText('property_address', 'Property address', 48, false),
            NvText('coverage', 'Coverage', 32, false),
            NvText('policy_no', 'Policy no.', 24, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },

    -- access. 30 days. These six have an ID box, so they print a serial. Levels 4-6 have no English png.
    access_propusnica_policija = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('role', 'Role', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_propusnica_bolnica = {
        category = 'access', layout = 'access', issuerJob = 'ambulance', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('role', 'Role', 24, false),
            NvText('department', 'Department', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_jail_security_card = {
        category = 'access', layout = 'access', issuerJob = 'pravosudna', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('role', 'Role', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_1 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('access_level', 'Access level', 12, false),
            NvText('department', 'Department', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_2 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_3 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_4 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvGrades('rank', 'Rank'),
        },
    },
    access_security_level_5 = { category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30 },
    access_security_level_6 = { category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30 },

    -- issuerJob = the job name from your framework (qb-core jobs.lua / ESX jobs table).
    -- Change it to your own job, e.g. access_maritime_police -> 'maritime'.
    -- Job access passes. Price 0. Positions are temporary until CardTemplateLayout is measured.
    -- A: date of issue and valid until are on the art (validDays 365).
    access_drivingteacher = {
        category = 'job', layout = 'job', issuerJob = 'drivingteacher', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_mechanic = {
        category = 'job', layout = 'job', issuerJob = 'mechanic', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_vanillaunicorn = {
        category = 'job', layout = 'job', issuerJob = 'vanillaunicorn', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_vineyardjob = {
        category = 'job', layout = 'job', issuerJob = 'vineyardjob', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    -- B: no dates on the art.
    access_lspd = {
        category = 'job', layout = 'job', issuerJob = 'police', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_bcso = {
        category = 'job', layout = 'job', issuerJob = 'sheriff', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_swat = {
        category = 'job', layout = 'job', issuerJob = 'atj', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_traffic_police = {
        category = 'job', layout = 'job', issuerJob = 'kobre', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_judicial_police = {
        category = 'job', layout = 'job', issuerJob = 'pravosudna', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_maritime_police = {
        category = 'job', layout = 'job', issuerJob = 'interventna', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_ems = {
        category = 'job', layout = 'job', issuerJob = 'ambulance', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_court = {
        category = 'job', layout = 'job', issuerJob = 'doj', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_realestate = {
        category = 'job', layout = 'job', issuerJob = 'realestate', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_taxi = {
        category = 'job', layout = 'job', issuerJob = 'taxi', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },
    access_vehicle_inspection = {
        category = 'job', layout = 'job', issuerJob = 'mechanic4', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('position', 'Position', 24, false),
            NvText('department', 'Department', 24, false),
            NvText('access_level', 'Access level', 12, false),
        },
        auto = { serial = NvSerial },
    },

    -- job: issuer is that job, no expiry, price 0. No png yet, so they stay hidden.
    card_atj                         = { category = 'job', layout = 'job', issuerJob = 'atj',            price = 0 },
    card_parliament                  = { category = 'job', layout = 'job', issuerJob = 'politician',     price = 0 },
    card_stp                         = { category = 'job', layout = 'job', issuerJob = 'nadzornik',      price = 0 },
    card_lsc_harmony                 = { category = 'job', layout = 'job', issuerJob = 'mechanic2',      price = 0 },
    card_lsc_lsia                    = { category = 'job', layout = 'job', issuerJob = 'mechanic3',      price = 0 },
    card_beeker                      = { category = 'job', layout = 'job', issuerJob = 'beeker',         price = 0 },
    card_bennys                      = { category = 'job', layout = 'job', issuerJob = 'bennys',         price = 0 },
    card_insertcoin                  = { category = 'job', layout = 'job', issuerJob = 'insertcoin',     price = 0 },
    card_yellowjack                  = { category = 'job', layout = 'job', issuerJob = 'yellowjack',     price = 0 },
    card_cyberbar                    = { category = 'job', layout = 'job', issuerJob = 'cyberbar',       price = 0 },
    card_irishpub                    = { category = 'job', layout = 'job', issuerJob = 'irishpub',       price = 0 },
    card_splitsides                  = { category = 'job', layout = 'job', issuerJob = 'splitsides',     price = 0 },
    card_limeys                      = { category = 'job', layout = 'job', issuerJob = 'limeys',         price = 0 },
    card_tequilala                   = { category = 'job', layout = 'job', issuerJob = 'tequilala',      price = 0 },
    card_catcafe                     = { category = 'job', layout = 'job', issuerJob = 'catcafe',        price = 0 },
    card_hotdog                      = { category = 'job', layout = 'job', issuerJob = 'hotdog',         price = 0 },
    card_cardealer                   = { category = 'job', layout = 'job', issuerJob = 'cardealer',      price = 0 },
    card_tow                         = { category = 'job', layout = 'job', issuerJob = 'tow',            price = 0 },
    card_itcomp                      = { category = 'job', layout = 'job', issuerJob = 'itcomp',         price = 0 },
    card_gruppe6                     = { category = 'job', layout = 'job', issuerJob = 'gruppe6',        price = 0 },
    card_umirovljenik                = { category = 'job', layout = 'job', issuerJob = 'umirovljenik',   price = 0 },
}

-- Unified layout (Claude, 2026-12-01). All cards are on one template.
-- y = vertical CENTER of the line. x = left start (center when align = "center").
-- Fields merge BY KEY into Config.CardTemplates[id].fields. issued/expires/serial are auto.
local P  = { x = 0.065, y = 0.305, w = 0.150, h = 0.410 }   -- was 0.068
local ID = { { x = 0.505, y = 0.899, color = '#FFFFFF', bold = true } }   -- was 0.893

Config.CardTemplateLayout = {
    access_bcso = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_court = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_drivingteacher = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_ems = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_jail_security_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'role', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_judicial_police = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_lspd = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_maritime_police = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_mechanic = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_propusnica_bolnica = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'role', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_propusnica_policija = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'role', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_realestate = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_security_level_1 = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_security_level_2 = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_security_level_3 = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.557, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.620, color = '#111111' }, expires = { x = 0.425, y = 0.691, color = '#111111' }, serial = ID },
    },
    access_swat = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_taxi = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_traffic_police = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_vanillaunicorn = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    access_vehicle_inspection = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    access_vineyardjob = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    business_blank_card = {
        photo = false,
        fields = {
            { key = 'note', x = 0.490, y = 0.570, color = '#111111', align = 'center', size = 0.060 },
        },
        auto = { serial = ID },
    },
    business_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'company', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'phone', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'email', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { serial = ID },
    },
    business_craft_permit = {
        photo = P,
        fields = {
            { key = 'business_name', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'owner', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'craft_type', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    business_document_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'contact', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'phone', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'service', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.691, color = '#111111' }, serial = ID },
    },
    business_permit = {
        photo = P,
        fields = {
            { key = 'business_name', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'owner', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'business_type', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'registration_no', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    car_insurance = {
        photo = P,
        fields = {
            { key = 'owner', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'vehicle', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'plate', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'policy_no', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'valid_from', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    car_registration = {
        photo = P,
        fields = {
            { key = 'owner', x = 0.425, y = 0.392, color = '#111111', size = 0.030 },
            { key = 'vehicle', x = 0.425, y = 0.452, color = '#111111', size = 0.030 },
            { key = 'plate', x = 0.425, y = 0.510, color = '#111111', size = 0.030 },
            { key = 'vin', x = 0.425, y = 0.570, color = '#111111', size = 0.030 },
            { key = 'registration_no', x = 0.425, y = 0.629, color = '#111111', size = 0.030 },
        },
        auto = { issued = { x = 0.425, y = 0.689, color = '#111111', size = 0.030 }, expires = { x = 0.425, y = 0.747, color = '#111111', size = 0.030 }, serial = ID },
    },
    health_insurance = {
        photo = P,
        fields = {
            { key = 'policyholder', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'insurance_no', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'coverage', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'provider', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.691, color = '#111111' }, serial = ID },
    },
    home_insurance = {
        photo = P,
        fields = {
            { key = 'policyholder', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'property_address', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'coverage', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'policy_no', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.691, color = '#111111' }, serial = ID },
    },
    official_bodyguard_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.392, color = '#111111', size = 0.030 },
            { key = 'lastname', x = 0.425, y = 0.452, color = '#111111', size = 0.030 },
            { key = 'position', x = 0.425, y = 0.510, color = '#111111', size = 0.030 },
            { key = 'company', x = 0.425, y = 0.570, color = '#111111', size = 0.030 },
            { key = 'license_no', x = 0.425, y = 0.629, color = '#111111', size = 0.030 },
            { key = 'privileges', x = 0.425, y = 0.689, color = '#111111', size = 0.030 },
        },
        auto = { expires = { x = 0.425, y = 0.747, color = '#111111', size = 0.030 }, serial = ID },
    },
    official_certificate = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'certificate_no', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'issued_by', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_clean_record_certificate = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'citizenid', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.557, color = '#111111' }, expires = { x = 0.425, y = 0.620, color = '#111111' }, serial = ID },
    },
    official_court_pass = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'access_level', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_donator_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.392, color = '#111111', size = 0.030 },
            { key = 'lastname', x = 0.425, y = 0.452, color = '#111111', size = 0.030 },
            { key = 'donator_level', x = 0.425, y = 0.510, color = '#111111', size = 0.030 },
            { key = 'package', x = 0.425, y = 0.570, color = '#111111', size = 0.030 },
            { key = 'access', x = 0.425, y = 0.629, color = '#111111', size = 0.030 },
            { key = 'privileges', x = 0.425, y = 0.689, color = '#111111', size = 0.030 },
        },
        auto = { expires = { x = 0.425, y = 0.747, color = '#111111', size = 0.030 }, serial = ID },
    },
    official_ems_badge = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'department', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_judge_pass = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_lawyer_pass = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_medical_certificate = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'citizenid', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.557, color = '#111111' }, expires = { x = 0.425, y = 0.620, color = '#111111' }, serial = ID },
    },
    official_police_badge = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.392, color = '#111111', size = 0.030 },
            { key = 'lastname', x = 0.425, y = 0.452, color = '#111111', size = 0.030 },
            { key = 'rank', x = 0.425, y = 0.510, color = '#111111', size = 0.030 },
            { key = 'department', x = 0.425, y = 0.570, color = '#111111', size = 0.030 },
            { key = 'badge_no', x = 0.425, y = 0.629, color = '#111111', size = 0.030 },
            { key = 'privileges', x = 0.425, y = 0.689, color = '#111111', size = 0.030 },
        },
        auto = { expires = { x = 0.425, y = 0.747, color = '#111111', size = 0.030 }, serial = ID },
    },
    official_president_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.392, color = '#111111', size = 0.030 },
            { key = 'lastname', x = 0.425, y = 0.452, color = '#111111', size = 0.030 },
            { key = 'position', x = 0.425, y = 0.510, color = '#111111', size = 0.030 },
            { key = 'government', x = 0.425, y = 0.570, color = '#111111', size = 0.030 },
            { key = 'term', x = 0.425, y = 0.629, color = '#111111', size = 0.030 },
            { key = 'privileges', x = 0.425, y = 0.689, color = '#111111', size = 0.030 },
        },
        auto = { expires = { x = 0.425, y = 0.747, color = '#111111', size = 0.030 }, serial = ID },
    },
    official_press_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.392, color = '#111111', size = 0.030 },
            { key = 'lastname', x = 0.425, y = 0.452, color = '#111111', size = 0.030 },
            { key = 'position', x = 0.425, y = 0.510, color = '#111111', size = 0.030 },
            { key = 'organization', x = 0.425, y = 0.570, color = '#111111', size = 0.030 },
            { key = 'license_no', x = 0.425, y = 0.629, color = '#111111', size = 0.030 },
            { key = 'privileges', x = 0.425, y = 0.689, color = '#111111', size = 0.030 },
        },
        auto = { expires = { x = 0.425, y = 0.747, color = '#111111', size = 0.030 }, serial = ID },
    },
    official_prosecutor_pass = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_supreme_court_pass = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    official_vip_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'position', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'access', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    personal_driver_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'driver_class', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.557, color = '#111111' }, expires = { x = 0.425, y = 0.620, color = '#111111' }, serial = ID },
    },
    personal_fishing_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    personal_hunting_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    personal_id_card = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'citizenid', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.557, color = '#111111' }, expires = { x = 0.425, y = 0.620, color = '#111111' }, serial = ID },
    },
    personal_identification = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'citizenid', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.557, color = '#111111' }, expires = { x = 0.425, y = 0.620, color = '#111111' }, serial = ID },
    },
    personal_marijuana_grow_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    personal_marijuana_use_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'citizenid', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.557, color = '#111111' }, expires = { x = 0.425, y = 0.620, color = '#111111' }, serial = ID },
    },
    personal_pilot_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'privileges', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    personal_taxi_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'company', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'plate', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.691, color = '#111111' }, serial = ID },
    },
    personal_weaponlicense = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'weapon_type', x = 0.425, y = 0.620, color = '#111111' },
            { key = 'license_no', x = 0.425, y = 0.691, color = '#111111' },
        },
        auto = { expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
    weapons_carry_license = {
        photo = P,
        fields = {
            { key = 'firstname', x = 0.425, y = 0.422, color = '#111111' },
            { key = 'lastname', x = 0.425, y = 0.490, color = '#111111' },
            { key = 'weapon_category', x = 0.425, y = 0.557, color = '#111111' },
            { key = 'weapon_type', x = 0.425, y = 0.620, color = '#111111' },
        },
        auto = { issued = { x = 0.425, y = 0.691, color = '#111111' }, expires = { x = 0.425, y = 0.758, color = '#111111' }, serial = ID },
    },
}

-- Server-name box is the same on every card now.
-- Set this in Config.ServerName.box and empty the per-card table:
-- Config.ServerName.box = { x = 0.083, y = 0.071, w = 0.418, h = 0.078 }
Config.CardServerNameLayout = {}

-- Police badge wallet. Pixels are on the 1600x1200 art. Code turns them into fractions.
-- Wallet file: <inspectorWallet>_wallet when the grade is in inspector,
-- else <wallet>_command_wallet when the grade is in command, else <wallet>_wallet.
Config.BadgeWallet = {
    enabled     = true,
    hideOldPoliceBadgeCard = true,   -- hides official_police_badge from the Card menu (do not delete it)
    displayWidth = 960,              -- px in the viewer, art is 1600x1200
    price = 0, validDays = 365,
    serialColor = '#F2D27A',         -- ID box is black
    serverName = { color = '#F2D27A', effect = 'glow', effectColor = '#000000' }, -- wallet only; cards use Config.ServerName
    layout = {                       -- pixels on 1600x1200 (from wallet_layout.json), convert to fractions in code
        photo        = { 241, 116, 318, 428 },
        name         = { 330, 670, 370, 45 },
        surname      = { 330, 722, 370, 45 },
        dateOfBirth  = { 330, 774, 370, 45 },
        rank         = { 330, 826, 370, 45 },
        badgeNo      = { 330, 878, 370, 45 },
        validUntil   = { 330, 930, 370, 45 },
        serial       = { 315, 1070, 225, 35 },
        serverName   = { 910, 82, 580, 51 },
        hologram     = { 432, 432, 112, 112 }, -- bottom-right of the photo (0.27, 0.36), not the badge
        badge        = { 920, 200, 560, 880 },  -- badge image centered, contain
    },
    -- job name in qb-core -> unit. grades: rank label (English) + badge file. command/inspector pick the wallet.
    units = {
        police = { wallet = 'lspd', inspectorWallet = 'lspd_inspector', command = { 8, 9, 10 }, inspector = { 7 },
            grades = {
                [0]  = { 'CADET',           'badge_lspd_0_cadet' },
                [1]  = { 'POLICE OFFICER',  'badge_lspd_1-2_officer' },
                [2]  = { 'SENIOR OFFICER',  'badge_lspd_1-2_officer' },
                [3]  = { 'SERGEANT',        'badge_lspd_3_sergeant' },
                [4]  = { 'STAFF SERGEANT',  'badge_lspd_4_staff_sergeant' },
                [5]  = { 'LIEUTENANT',      'badge_lspd_5_lieutenant' },
                [6]  = { 'CAPTAIN',         'badge_lspd_6_captain' },
                [7]  = { 'INSPECTOR',       'badge_lspd_7_inspector' },
                [8]  = { 'DEPUTY CHIEF',    'badge_lspd_8_deputy_chief' },
                [9]  = { 'ASSISTANT CHIEF', 'badge_lspd_9_assistant_chief' },
                [10] = { 'CHIEF OF POLICE', 'badge_lspd_10_chief' },
            } },
        sheriff = { wallet = 'bcso', inspectorWallet = 'bcso_detective', command = { 7, 8 }, inspector = { 4 },
            grades = {
                [0] = { 'DEPUTY TRAINEE', 'badge_bcso_0-2_deputy' },
                [1] = { 'DEPUTY SHERIFF', 'badge_bcso_0-2_deputy' },
                [2] = { 'SENIOR DEPUTY',  'badge_bcso_0-2_deputy' },
                [3] = { 'SERGEANT',       'badge_bcso_3_sergeant' },
                [4] = { 'DETECTIVE',      'badge_bcso_4_detective' },
                [5] = { 'LIEUTENANT',     'badge_bcso_5_lieutenant' },
                [6] = { 'CAPTAIN',        'badge_bcso_6_captain' },
                [7] = { 'UNDERSHERIFF',   'badge_bcso_7_undersheriff' },
                [8] = { 'SHERIFF',        'badge_bcso_8_sheriff' },
            } },
        kobre = { wallet = 'sahp', command = { 5, 6 },
            grades = {
                [0] = { 'CADET',           'badge_sahp_0_cadet' },
                [1] = { 'OFFICER',         'badge_sahp_1-2_officer' },
                [2] = { 'OFFICER',         'badge_sahp_1-2_officer' },
                [3] = { 'SENIOR OFFICER',  'badge_sahp_3_senior_officer' },
                [4] = { 'SERGEANT',        'badge_sahp_4_sergeant' },
                [5] = { 'ASSISTANT CHIEF', 'badge_sahp_5_assistant_chief' },
                [6] = { 'CHIEF',           'badge_sahp_6_chief' },
            } },
        atj = { wallet = 'swat', command = { 5, 6 },
            grades = {
                [0] = { 'CANDIDATE',        'badge_swat_0_candidate' },
                [1] = { 'OPERATOR',         'badge_swat_1-2_operator' },
                [2] = { 'SENIOR OPERATOR',  'badge_swat_1-2_operator' },
                [3] = { 'TEAM LEADER',      'badge_swat_3_team_leader' },
                [4] = { 'ELEMENT LEADER',   'badge_swat_4_element_leader' },
                [5] = { 'DEPUTY COMMANDER', 'badge_swat_5_deputy_commander' },
                [6] = { 'SWAT COMMANDER',   'badge_swat_6_commander' },
            } },
        -- No job yet. Owner uncomments and sets the real job name + grades when the job exists.
        -- port_police = { wallet = 'port_police', command = { 3, 4, 5 }, grades = {
        --     [1] = { 'OFFICER', 'badge_port_1_officer' }, [2] = { 'SERGEANT', 'badge_port_2_sergeant' },
        --     [3] = { 'LIEUTENANT', 'badge_port_3_lieutenant' }, [4] = { 'CAPTAIN', 'badge_port_4_captain' },
        --     [5] = { 'CHIEF', 'badge_port_5_chief' } } },
        -- traffic = { wallet = 'traffic', command = { 3, 4, 5 }, grades = {
        --     [1] = { 'OFFICER', 'badge_traffic_1_officer' }, [2] = { 'SERGEANT', 'badge_traffic_2_sergeant' },
        --     [3] = { 'LIEUTENANT', 'badge_traffic_3_lieutenant' }, [4] = { 'CAPTAIN', 'badge_traffic_4_captain' },
        --     [5] = { 'CHIEF', 'badge_traffic_5_chief' } } },
    },
}

-- Other resources may read a document. They cannot change it.
-- A call from a resource that is not on this list returns nil and is logged once.
-- Job and access cards, and the badge wallet, are revoked on the next police
-- check when the holder no longer has that job. Set revokeOnJobLeave = false
-- on one template to keep that card.
Config.ExportAllowlist = {} -- resource names allowed to call the read-only exports

-- Show an official card to one nearby player. The item stays in the owner's inventory.
Config.ShowCard = {
    enabled       = true,
    distance      = 3.0,
    cooldown      = 5,
    autoClose     = 15,
    requireAccept = false,
    anim          = { dict = 'paper_1_rcm_alt1-9', clip = 'player_one_dual-9', duration = 2500 },
}

-- Small animated hologram in the bottom-right of the photo on every official card.
-- The badge wallet keeps its own hologram box and does not use this.
Config.PhotoHologram = {
    enabled   = true,  -- hologram on the photo corner
    size      = 0.28,
    sealShine = false, -- true = also animate the OFFICIAL DOCUMENT seal (both places)
}

-- One key or one command shows the badge wallet or the ID card to the nearest player.
Config.QuickShow = {
    enabled      = true,
    badgeCommand = 'badge',
    idCommand    = 'showid',
    idTemplates  = { 'personal_id_card', 'personal_identification' },
}

-- Lost, stolen or active cards can be bought again. The old serial becomes replaced.
-- Same desk as the first-ID NPC. This ped stands a step aside so the two do not stack.
-- example coords, change for your map
Config.DuplicateDesk = {
    enabled     = true,
    price       = 150,          -- per document
    maxPerVisit = 10,
    maxPerDay   = 5,
    distance    = 3.0,
    newPhoto    = false,        -- reuse the photo from the old document
    keepExpiry  = true,         -- duplicate keeps the original expiry date
    account     = 'bank',       -- 'bank' or 'cash'
    locations = {
        { coords = vector4(438.48, -978.76, 30.69, 132.46), ped = 's_f_y_cop_01' }, -- example coords, change for your map
    },
}
