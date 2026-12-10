Config = {}

-- ══════════════════════════════════════════
-- LOCALE
-- ══════════════════════════════════════════
Config.Locale = 'en' -- 'en', 'hr', 'de', 'es', 'fr'

-- Inventory bridge. auto uses ox_inventory when it is started.
-- 'auto' | 'ox' | 'qb-inventory' | 'ps-inventory' | 'qs-inventory'
-- ox, qb-inventory and ps-inventory exist in this version. qs does not yet.
Config.Inventory = { provider = 'auto' }

-- Target eye. auto uses ox_target when it is started, otherwise qb-target.
-- 'auto' | 'ox_target' | 'qb-target'
Config.Target = { provider = 'auto' }

-- ══════════════════════════════════════════
-- PRINTER TYPES
-- stashSlots: one stack each of paper, B/W toner and colour toner.
-- stashWeight fits a spare load: 2x the paper that fills maxPaper, plus 2 of each toner.
-- ══════════════════════════════════════════
Config.Printers = {
    small = {
        item        = 'printer_small',
        model       = 'v_res_printer',
        maxPaper    = 50,
        maxToner    = 100,
        speed       = 3.0,    -- seconds per page
        stashSlots  = 3,
        stashWeight = 2200,   -- 2 paper packs + 2 B/W + 2 colour
    },
    medium = {
        item        = 'printer_medium',
        model       = 'prop_printer_01',
        maxPaper    = 200,
        maxToner    = 100,
        speed       = 1.5,
        stashSlots  = 3,
        stashWeight = 5400,  -- 8 paper packs + 2 B/W + 2 colour
    },
    large = {
        item        = 'printer_large',
        model       = 'v_med_cor_photocopy',
        maxPaper    = 500,
        maxToner    = 100,
        speed       = 0.8,
        stashSlots  = 3,
        stashWeight = 11000,  -- 20 paper packs + 2 B/W + 2 colour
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

-- Terminal true: one target option opens the NUI terminal. Stash stays separate.
-- Terminal false: the 1.0.0 ox_target menus.
Config.Nui = {
    Terminal = true,
    Panels = true, -- false keeps the ox_lib menus for check, show, report, history and journal
    ServerName = '', -- laptop top bar. Empty uses Config.ServerName.text. Both empty hides the box. Never "My Server".
}

-- Use on the item opens the laptop. command '' means no chat command.
Config.Laptop = {
    enabled = true,
    item    = 'documents_laptop',
    command = '',
    -- Same order as the old ox_lib menus: card first (free image, then Config.CardCategories), then A5, then A4.
    categoryOrder = { 'free', 'personal', 'official', 'business', 'insurance', 'access', 'job', 'a5', 'a4' },
    guide = true,
    -- Home "Expiring soon". Active cards of this player that expire within this many days. 1 to 365.
    expiringDays = 30,
}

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
-- issuerJob: the boss of that job, plus the issuers the boss appoints (Config.MaxIssuersPerJob).
-- image defaults to <id>.png. A missing file is hidden and cannot be printed.
-- Names shown to players live in locales (card_cat_* and card_tpl_*).
-- access_security_level_4..6 stay in the list and stay hidden until a png exists.
-- ══════════════════════════════════════════
Config.CardImagePath    = 'html/img/cards/'
Config.CardDisplayWidth = 840             -- px. Source art is 420x236, shown at 2x

-- Drawn in the empty box at the top of every card. Not translated.
-- A card may override color, effect and box in Config.CardTemplateLayout[id].serverName.
Config.ServerName = {
    text        = '',                 -- buyer sets the server name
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
Config.SerialFormat     = 'DOC%06d'
Config.CardItem         = 'document_business_card'
-- Passport booklet. Same issue path as the ID card, same inventory item (Config.CardItem).
-- color false keeps the orange art. A '#RRGGBB' tints passport_tint.png. birthplace false = the issuer types it.
Config.Passport = {
    enabled     = true,
    color       = false,
    countryCode = 'SAN',
    nationality = 'SAN ANDREAS',
    birthplace  = false,
    price       = 500,
    validYears  = 10,
}
-- Bosses always issue their job's cards. This is how many extra employees a boss may appoint.
Config.MaxIssuersPerJob = 2
-- true: nevera_documents.admin can see and print every card in an enabled category.
-- A category with enabled = false stays hidden, for an admin too.
Config.AdminIssueAll = true
-- jobs: a boss or an appointed issuer of one of these jobs, on duty, may print a card
-- whose own issuer is off duty. onlyWhenNoneOnline true waits until nobody with the
-- card's issuerJob is on duty. adminOnly, membership, job cards and the job-manager card
-- never use this. The server caches the on-duty check for 30 seconds.
Config.FallbackIssuers = {
    enabled = true,
    jobs = { 'police' },
    onlyWhenNoneOnline = true,
}

-- issuerJob on a template is one job name, or a list of job names.
-- A missing or bad name is dropped. An empty result means the card does not load.
function IssuerJobList(value)
    local out = {}
    local function push(job)
        if type(job) ~= 'string' or #job < 1 or #job > 50 or not job:match('^[%w_]+$') then return end
        for i = 1, #out do
            if out[i] == job then return end
        end
        out[#out + 1] = job
    end
    if type(value) == 'string' then
        push(value)
        return out
    end
    if type(value) ~= 'table' then return out end
    for i = 1, #value do
        push(value[i])
    end
    return out
end

function IssuerJobHas(value, job)
    if type(job) ~= 'string' then return false end
    local list = IssuerJobList(value)
    for i = 1, #list do
        if list[i] == job then return true end
    end
    return false
end
-- Free image on the Card menu. enabled false hides it. jobs nil = every job. jobs = { 'police' } limits it.
Config.FreeImage = { enabled = false, jobs = nil }  -- false: nobody sees Free image; enabled = true + jobs = { 'realestate' } limits it to those jobs

-- Product default is '$' before the amount.
Config.Currency = { symbol = '$', position = 'before' }

-- Who may check a document. The server decides; the client only shows the result.
Config.Verify = {
    jobs     = { 'police' },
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

-- First ID when no police issuer is on duty. Owner: move these coords to the Mission Row front desk.
-- The ped stands on this floor. A new character gets a waypoint to the same point (export GetFirstIdDesk).
Config.FirstIdDesk = {
    enabled = true,
    coords  = vector4(442.3033, -979.0457, 29.69, 90.0), -- Mission Row lobby, in front of the reception desk
    ped     = 's_m_y_cop_01',
    price   = 0,
}

-- Parties come from this list (citizenid leaders). bk_politicalsystem is not used.
-- Gang cards stay off until gang.enabled is true.
-- lockColors: the gang colour comes only from gang.colors. A string is the primary colour.
-- primary tints the card. secondary is the name in the black box when that colour is light.
Config.Memberships = {
    party = {
        enabled = true,
        list = {
            -- { id = 'party1', label = 'Party name', leaders = { 'CITIZENID' } },
        },
    },
    gang = {
        enabled = false,  -- Tebex default. Set true to print gang cards.
        lockColors = true,
        colors = {
            ballas   = { primary = '#8466E2', secondary = '#43396F' },
            cartel   = { primary = '#000000', secondary = '#D6B563' },
            families = { primary = '#72CC72', secondary = '#396639' },
            lostmc   = { primary = '#000000', secondary = '#F0F0F0' },
            triads   = { primary = '#E03232', secondary = '#701919' },
            vagos    = { primary = '#F0C850', secondary = '#7E6B29' },
        },
    },
    defaultColor = '#9AA0A6',
    presets = { '#2F6FE0', '#E06A1F', '#12A4B4', '#E040A0', '#8BC34A', '#C2185B', '#5D4037', '#FFD7A8' },  -- all pass the 60 rule vs gang primary+secondary
}

-- Universal job card. Jobs without their own card art use one silver card in the job colour.
Config.JobCards = {
    enabled = true,
    bossIsManager = false,
    requireDuty = true,
    maxOfficers = 5,
    maxManagersPerJob = 3,
    exclude = { 'unemployed' },
    defaultColor = '#9AA0A6',
    presets = { '#2F6FE0', '#E06A1F', '#12A4B4', '#E040A0', '#8BC34A', '#C2185B', '#5D4037', '#FFD7A8' },  -- all pass the 60 rule vs gang primary+secondary
    -- Optional logo per job on the universal job card. Key = job name, value = file in html/img/joblogos/.
    -- PNG or WEBP, square, transparent background works best (256x256 is enough).
    -- The extension must be lowercase (.png or .webp, not .PNG).
    -- A job that is not listed, or whose file is missing, keeps the default icon.
    logos = {
        -- burgershot = 'burgershot.png',
    },
}

Config.CardCategories = {
    { id = 'personal',  enabled = true },
    { id = 'official',  enabled = true },
    { id = 'party',     enabled = true },
    { id = 'gang',      enabled = true },
    { id = 'business',  enabled = true },
    { id = 'insurance', enabled = true },
    { id = 'access',    enabled = true },
    { id = 'job',       enabled = true },
    -- A5 and A4 are print formats in Config.Laptop.categoryOrder, not card templates.
    { id = 'a5',        enabled = true },
    { id = 'a4',        enabled = true },
}

-- Missing enabled means on. A category id that is not listed here stays on.
function CategoryEnabled(id)
    if type(id) ~= 'string' or id == '' then return true end
    local defs = Config.CardCategories
    if type(defs) ~= 'table' then return true end
    for i = 1, #defs do
        local cat = defs[i]
        if type(cat) == 'table' and cat.id == id then
            if cat.enabled == nil then return true end
            return cat.enabled == true
        end
    end
    return true
end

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
    -- Open booklet, 1536 x 1024. Not the 420 x 236 card face.
    passport = {
        fontSize = 0.024,
        color    = '#1A1A1A',
        serverName = false,
        photo    = { x = 0.522, y = 0.190, w = 0.152, h = 0.313 },
        fields = {
            { key = 'lastname',    x = 0.692, y = 0.176 },
            { key = 'firstname',   x = 0.692, y = 0.248 },
            { key = 'nationality', x = 0.692, y = 0.320 },
            { key = 'birthdate',   x = 0.692, y = 0.392 },
            { key = 'sex',         x = 0.692, y = 0.464 },
            { key = 'birthplace',  x = 0.788, y = 0.464 },
            { key = 'mrz1',        x = 0.529, y = 0.764 },
            { key = 'mrz2',        x = 0.529, y = 0.820 },
        },
        auto = {
            issued  = { x = 0.692, y = 0.535 },
            expires = { x = 0.692, y = 0.605 },
            serial  = { x = 0.692, y = 0.675 },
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
    membership = {
        fontSize = 0.026,
        color    = '#111111',
        photo    = { x = 0.045, y = 0.330, w = 0.175, h = 0.390 },
    },
    job_universal = {
        fontSize = 0.034,
        color    = '#111111',
        photo    = { x = 0.045, y = 0.299, w = 0.200, h = 0.402 },
        fields = {
            { key = 'joblabel', label = 'Job', fill = 'job', x = 0.500, y = 0.255, align = 'center', color = '#FFFFFF', bold = true, size = 0.040, fit = 0.70, minSize = 0.022 },
            { key = 'firstname', label = 'Name', type = 'text', max = 24, required = true, bind = 'target', source = 'firstname', x = 0.445, y = 0.443, color = '#111111' },
            { key = 'lastname', label = 'Surname', type = 'text', max = 24, required = true, bind = 'target', source = 'lastname', x = 0.445, y = 0.520, color = '#111111' },
            { key = 'function', label = 'Function', type = 'text', max = 24, required = true, x = 0.445, y = 0.600, color = '#111111' },
            { key = 'job', fill = 'jobid', hidden = true },
        },
        auto = {
            expires = { x = 0.445, y = 0.680, color = '#111111' },
            serial = { { x = 0.525, y = 0.872, color = '#FFFFFF', bold = true } },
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
    'personal_id_card', 'personal_passport', 'personal_identification', 'personal_pensioner_card', 'personal_driver_license',
    'personal_weaponlicense', 'weapons_carry_license', 'personal_pilot_license', 'personal_fishing_license',
    'personal_hunting_license', 'personal_taxi_license', 'personal_marijuana_grow_license', 'personal_marijuana_use_license',
    'official_lawyer_pass', 'official_prosecutor_pass', 'official_judge_pass', 'official_supreme_court_pass',
    'official_court_pass', 'official_ems_badge', 'official_police_badge', 'official_president_card',
    'official_press_card', 'official_bodyguard_card', 'official_vip_card', 'official_donator_card', 'official_certificate',
    'business_permit', 'business_craft_permit', 'business_card', 'business_document_card', 'business_blank_card',
    'party_card', 'gang_card',
    'car_insurance', 'car_registration', 'health_insurance', 'home_insurance',
    'access_propusnica_policija', 'access_propusnica_bolnica', 'access_jail_security_card',
    'access_security_level_1', 'access_security_level_2', 'access_security_level_3',
    'access_security_level_4', 'access_security_level_5', 'access_security_level_6',
    'access_drivingteacher', 'access_mechanic', 'access_vanillaunicorn', 'access_vineyardjob',
    'access_lspd', 'access_bcso', 'access_swat', 'access_traffic_police', 'access_judicial_police',
    'access_maritime_police', 'access_ems', 'access_court', 'access_realestate', 'access_taxi',
    'access_vehicle_inspection',
    'job_manager_card',
    'job_worker_card',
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

-- Levels per card. Each card has its own list; one card never uses another card's levels.
-- privileges[category] = list for that category; ['*'] = list for any other category.
-- Server owners may add, remove or rename freely.
Config.CardLevels = {
    personal_driver_license = {
        categories = { 'AM', 'A1', 'A2', 'A', 'B', 'BE', 'C1', 'C', 'CE', 'D' },
        privileges = {
            AM = { 'Standard' },
            A1 = { 'Standard' }, A2 = { 'Standard' }, A = { 'Standard', 'Instructor' },
            B  = { 'Standard', 'Instructor' },
            BE = { 'Standard', 'Instructor' },
            C1 = { 'Standard', 'Professional driver' },
            C  = { 'Standard', 'Professional driver', 'Hazardous goods (ADR)' },
            CE = { 'Standard', 'Professional driver', 'Hazardous goods (ADR)' },
            D  = { 'Standard', 'Professional driver', 'Instructor' },
        },
    },
    personal_pilot_license = {
        categories = { 'PPL', 'CPL', 'ATPL', 'PPL-H', 'CPL-H' },
        privileges = {
            PPL  = { 'VFR', 'Night flight' },
            CPL  = { 'VFR', 'IFR', 'Night flight' },
            ATPL = { 'VFR', 'IFR', 'Night flight', 'Instructor' },
            ['PPL-H'] = { 'VFR', 'Night flight' },
            ['CPL-H'] = { 'VFR', 'IFR', 'Night flight', 'Instructor' },
        },
    },
    personal_fishing_license = {
        categories = { 'Freshwater', 'Saltwater', 'Commercial' },
        privileges = {
            Freshwater = { 'Rod' },
            Saltwater  = { 'Rod', 'Boat' },
            Commercial = { 'Rod', 'Net', 'Boat' },
        },
    },
    personal_hunting_license = {
        categories = { 'Small game', 'Big game', 'Birds' },
        privileges = {
            ['Small game'] = { 'Shotgun', 'Bow' },
            ['Big game']   = { 'Rifle', 'Bow' },
            Birds          = { 'Shotgun' },
        },
    },
    personal_marijuana_grow_license = {
        categories = { 'Medical', 'Recreational' },
        privileges = { ['*'] = { 'Level 1 (5 plants)', 'Level 2 (15 plants)', 'Level 3 (30 plants)' } },
    },
    official_bodyguard_card = {
        privileges = { ['*'] = { 'Unarmed', 'Armed', 'Armed + Vehicle' } },
    },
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

-- part is 'categories' or 'privileges'. Privileges use dependsOn = 'category',
-- or no dependsOn when the card only has privileges['*'].
-- The list is Config.CardLevels[templateId] and is not shared with another card.
local function NvLevel(key, label, templateId, part, dependsOn)
    if key ~= 'category' and key ~= 'privileges' then
        error('NvLevel key is not supported: ' .. tostring(key))
    end
    if part ~= 'categories' and part ~= 'privileges' then
        error('NvLevel part is not supported: ' .. tostring(part))
    end
    if type(templateId) ~= 'string' or not templateId:match('^[%w_]+$') or #templateId > 64 then
        error('NvLevel card is not supported: ' .. tostring(templateId))
    end
    if part == 'privileges' then
        if dependsOn ~= nil and dependsOn ~= 'category' then
            error('NvLevel privileges need the category field or no field')
        end
    elseif dependsOn ~= nil then
        error('NvLevel categories do not depend on another field')
    end
    return {
        key = key, label = label, type = 'select', required = true,
        optionsKey = 'CardLevels', levelCard = templateId, levelPart = part,
        dependsOn = dependsOn,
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
    nationality = 24, gender = 1, sex = 1,
}
local NV_TARGET_SOURCE = {
    firstname = true, lastname = true, citizenid = true, birthdate = true, fullname = true,
    licence_class = true, nationality = true, gender = true, gradeName = true,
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

-- Rank is filled from the recipient. The issuer cannot type it.
local function NvJobGrade(key, label)
    if key ~= 'position' then
        error('NvJobGrade key is not supported: ' .. tostring(key))
    end
    return {
        key = key, label = label, type = 'text', max = 24, required = true,
        bind = 'target', source = 'gradeName',
    }
end

-- The number comes from the template id access_security_level_1 .. _6. The issuer cannot type it.
local function NvJobLevel(key, label)
    if key ~= 'access_level' then
        error('NvJobLevel key is not supported: ' .. tostring(key))
    end
    return { key = key, label = label, type = 'text', max = 12, required = true, fill = 'cardlevel' }
end

-- Department or access level. The list is Config.JobCardOptions for the template job.
local function NvJobSelect(key, label)
    if key ~= 'department' and key ~= 'access_level' then
        error('NvJobSelect key is not supported: ' .. tostring(key))
    end
    return { key = key, label = label, type = 'jobselect', required = true, max = key == 'access_level' and 12 or 24 }
end

local NvIssued = {}
local NvExpires = {}
local NvSerial = { {} }

-- Choices for job access cards. Key = job name. 'default' is used for any job not listed.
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
    personal_passport = {
        category = 'personal', layout = 'passport', issuerJob = 'police', price = 500, validDays = 3650,
        image = 'passport.png', tintMask = 'passport_tint.png',
        fields = {
            { key = 'lastname', label = 'Surname', type = 'text', max = 24, required = true, bind = 'target', source = 'lastname', uppercase = true, bold = true, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'firstname', label = 'Name', type = 'text', max = 24, required = true, bind = 'target', source = 'firstname', uppercase = true, bold = true, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'nationality', label = 'Nationality', type = 'text', max = 24, required = true, bind = 'target', source = 'nationality', bold = true, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'birthdate', label = 'Date of birth', type = 'text', max = 16, required = true, bind = 'target', source = 'birthdate', bold = true, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'sex', label = 'Sex', type = 'text', max = 1, required = true, bind = 'target', source = 'gender', bold = true, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'birthplace', label = 'Place of birth', type = 'text', max = 20, required = true, bold = true, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'mrz1', label = 'MRZ', fill = 'mrz', font = 'Courier New', bold = true, size = 0.032, minSize = 0.012, fit = 0.46, color = '#1A1A1A', align = 'left' },
            { key = 'mrz2', label = 'MRZ', fill = 'mrz', font = 'Courier New', bold = true, size = 0.032, minSize = 0.012, fit = 0.46, color = '#1A1A1A', align = 'left' },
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
    personal_pensioner_card = {
        category = 'personal', layout = 'personal', issuerJob = { 'police' },
        hidden = true, -- off until the buyer sets requireTargetJob and hidden = false
        price = 0, validDays = nil,
        image = 'official_pensioner_card.png',
        photo = { x = 0.062, y = 0.332, w = 0.152, h = 0.306 },
        fields = {
            { key = 'firstname', label = 'Name', type = 'text', max = 24, required = true, bind = 'target', source = 'firstname', uppercase = true, bold = true, size = 0.034, color = '#1A1A1A', align = 'left' },
            { key = 'lastname', label = 'Surname', type = 'text', max = 24, required = true, bind = 'target', source = 'lastname', uppercase = true, bold = true, size = 0.034, color = '#1A1A1A', align = 'left' },
            { key = 'status', label = 'Status', fill = 'fixed', locale = 'pensioner_status', bold = true, size = 0.034, color = '#1A1A1A', align = 'left' },
            { key = 'expires', label = 'Valid until', fill = 'fixed', locale = 'valid_lifetime', bold = true, size = 0.034, color = '#1A1A1A', align = 'left' },
        },
        auto = { serial = { x = 0.472, y = 0.885, color = '#FFFFFF', bold = true } },
    },
    personal_driver_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        requiresLicence = 'driver',
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvLevel('category', 'Category', 'personal_driver_license', 'categories'),
            NvLevel('privileges', 'Privileges', 'personal_driver_license', 'privileges', 'category'),
            -- Printed on the Driver class line. The issuer does not type this.
            { key = 'driver_class', label = 'Driver class', fill = 'levels' },
            { key = 'license_no', label = 'License no.', fill = 'serial' },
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
            NvLevel('category', 'Category', 'personal_pilot_license', 'categories'),
            NvLevel('privileges', 'Privileges', 'personal_pilot_license', 'privileges', 'category'),
            { key = 'license_no', label = 'License no.', fill = 'serial' },
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_fishing_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvLevel('category', 'Category', 'personal_fishing_license', 'categories'),
            NvLevel('privileges', 'Privileges', 'personal_fishing_license', 'privileges', 'category'),
            { key = 'license_no', label = 'License no.', fill = 'serial' },
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    personal_hunting_license = {
        category = 'personal', layout = 'personal', issuerJob = 'police', price = 50, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvLevel('category', 'Category', 'personal_hunting_license', 'categories'),
            NvLevel('privileges', 'Privileges', 'personal_hunting_license', 'privileges', 'category'),
            { key = 'license_no', label = 'License no.', fill = 'serial' },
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
            NvLevel('category', 'Category', 'personal_marijuana_grow_license', 'categories'),
            NvLevel('privileges', 'Privileges', 'personal_marijuana_grow_license', 'privileges', 'category'),
            { key = 'license_no', label = 'License no.', fill = 'serial' },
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
        category = 'official', layout = 'official', issuerJob = 'judge', price = 0, validDays = 365,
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
        category = 'official', layout = 'official', issuerJob = 'judge', price = 0, validDays = 365,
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
        category = 'official', layout = 'official', issuerJob = 'judge', price = 0, validDays = 365,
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
        category = 'official', layout = 'official', issuerJob = 'judge', price = 0, validDays = 365,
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
        category = 'official', layout = 'official', issuerJob = 'judge', price = 0, validDays = 365,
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
        category = 'official', layout = 'official', issuerJob = 'politician', adminOnly = true, price = 0, validDays = 365,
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
            { key = 'license_no', label = 'License no.', fill = 'serial' },
            NvLevel('privileges', 'Privileges', 'official_bodyguard_card', 'privileges'),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    official_vip_card = {
        category = 'official', layout = 'official', issuerJob = 'politician', adminOnly = true, price = 0, validDays = 365,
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
        category = 'official', layout = 'official', issuerJob = 'politician', adminOnly = true, price = 0, validDays = 365,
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

    -- business. Existing permits keep price 100. Issued by judge.
    business_permit = {
        category = 'business', layout = 'business', issuerJob = 'judge', price = 100, validDays = 365,
        fields = {
            NvText('business_name', 'Business name', 32, true),
            NvTarget('owner', 'Owner', 'fullname'),
            NvText('business_type', 'Business type', 24, false),
            NvText('registration_no', 'Registration no.', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    business_craft_permit = {
        category = 'business', layout = 'business', issuerJob = 'judge', price = 100, validDays = 365,
        fields = {
            NvText('business_name', 'Business name', 32, true),
            NvTarget('owner', 'Owner', 'fullname'),
            NvText('craft_type', 'Craft type', 24, false),
            NvText('license_no', 'License no.', 24, false),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    business_card = {
        category = 'business', layout = 'business', issuerJob = 'judge', price = 0,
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
        category = 'business', layout = 'business', issuerJob = 'judge', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name', 'fullname'),
            NvText('contact', 'Contact', 32, false),
            NvText('phone', 'Phone', 20, false),
            NvText('service', 'Service', 32, false),
        },
        auto = { expires = NvExpires, serial = NvSerial },
    },
    business_blank_card = {
        category = 'business', layout = 'business', issuerJob = 'judge', price = 0, photo = false,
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
        category = 'insurance', layout = 'business', issuerJob = { 'ambulance', 'police' }, price = 0, validDays = 365,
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
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_propusnica_bolnica = {
        category = 'access', layout = 'access', issuerJob = 'ambulance', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('role', 'Role', 24, false),
            NvJobSelect('department', 'Department'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_jail_security_card = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvText('role', 'Role', 24, false),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_1 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobLevel('access_level', 'Access level'),
            NvJobSelect('department', 'Department'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_2 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobLevel('access_level', 'Access level'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_3 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobLevel('access_level', 'Access level'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_security_level_4 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvGrades('rank', 'Rank'),
            NvJobLevel('access_level', 'Access level'),
        },
    },
    access_security_level_5 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvJobLevel('access_level', 'Access level'),
        },
    },
    access_security_level_6 = {
        category = 'access', layout = 'access', issuerJob = 'police', price = 0, validDays = 30,
        fields = {
            NvJobLevel('access_level', 'Access level'),
        },
    },

    -- issuerJob = the job name from your framework (qb-core jobs.lua / ESX jobs table).
    -- Change it to your own job, e.g. access_maritime_police -> 'maritime'.
    -- Job access passes. Price 0. Positions are temporary until CardTemplateLayout is measured.
    -- A: date of issue and valid until are on the art (validDays 365).
    access_drivingteacher = {
        category = 'job', layout = 'job', issuerJob = 'drivingteacher', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_mechanic = {
        category = 'job', layout = 'job', issuerJob = 'mechanic', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_vanillaunicorn = {
        category = 'job', layout = 'job', issuerJob = 'vanillaunicorn', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    access_vineyardjob = {
        category = 'job', layout = 'job', issuerJob = 'vineyard', price = 0, validDays = 365,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
        },
        auto = { issued = NvIssued, expires = NvExpires, serial = NvSerial },
    },
    -- B: no dates on the art.
    access_lspd = {
        category = 'job', layout = 'job', issuerJob = 'police', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_bcso = {
        category = 'job', layout = 'job', issuerJob = 'sheriff', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_swat = {
        category = 'job', layout = 'job', issuerJob = 'police', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_traffic_police = {
        category = 'job', layout = 'job', issuerJob = 'police', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_judicial_police = {
        category = 'job', layout = 'job', issuerJob = 'police', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_maritime_police = {
        category = 'job', layout = 'job', issuerJob = 'police', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_ems = {
        category = 'job', layout = 'job', issuerJob = 'ambulance', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_court = {
        category = 'job', layout = 'job', issuerJob = 'judge', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_realestate = {
        category = 'job', layout = 'job', issuerJob = 'realestate', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_taxi = {
        category = 'job', layout = 'job', issuerJob = 'taxi', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },
    access_vehicle_inspection = {
        category = 'job', layout = 'job', issuerJob = 'mechanic', price = 0,
        fields = {
            NvTarget('firstname', 'Name'),
            NvTarget('lastname', 'Surname'),
            NvJobGrade('position', 'Position'),
            NvJobSelect('department', 'Department'),
            NvJobSelect('access_level', 'Access level'),
        },
        auto = { serial = NvSerial },
    },

    -- card_* below use layout job_universal (one silver card, job colour). access_* stay on layout job.
    job_manager_card = {
        category = 'job', layout = 'job_universal', issuerJob = 'jobcards', jobManager = true,
        image = 'universal_manager_card.png', tintMask = 'universal_job_card_tint.png',
        price = 0, validDays = 365,
    },

    -- One worker card for every eligible job. The job is the issuer's own job (a manager),
    -- or picked from a list (an admin). Jobs with their own access_* card keep that card.
    job_worker_card = {
        category = 'job', layout = 'job_universal', jobCard = true, genericJob = true,
        image = 'universal_job_card.png', tintMask = 'universal_job_card_tint.png',
        price = 0, validDays = 365,
    },

    -- Organisation name sits in the black box, top right. Serial sits in the ID box.
    -- membership_card stays for cards already issued. It is not shown in Print.
    membership_card = {
        category = 'membership', layout = 'membership', issuerJob = 'membership', membership = true, hidden = true,
        image = 'universal_member_card.png', tintMask = 'universal_member_card_tint.png',
        price = 0, validDays = 365,
        photo = { x = 0.045, y = 0.330, w = 0.175, h = 0.390 },
        fields = {
            { key = 'firstname', label = 'Name', type = 'text', max = 24, required = true, bind = 'target', source = 'firstname', x = 0.420, y = 0.394, color = '#111111' },
            { key = 'lastname', label = 'Surname', type = 'text', max = 24, required = true, bind = 'target', source = 'lastname', x = 0.420, y = 0.486, color = '#111111' },
            { key = 'function', label = 'Function', type = 'text', max = 24, required = true, x = 0.420, y = 0.580, color = '#111111' },
            { key = 'organization', label = 'Organisation', fill = 'org', x = 0.838, y = 0.398, color = '#FFFFFF', align = 'center', size = 0.040, bold = true, fit = 0.18, minSize = 0.022 },
        },
        auto = {
            expires = { x = 0.420, y = 0.677, color = '#111111' },
            serial = { { x = 0.512, y = 0.862, color = '#FFFFFF', bold = true } },
        },
    },
}

-- Same art as membership_card. Print shows these two. The old id stays hidden above.
local function copyMemberCard(id, category, kind)
    local src = Config.CardTemplates.membership_card
    local fields = {}
    for i = 1, #src.fields do fields[i] = src.fields[i] end
    Config.CardTemplates[id] = {
        category = category, layout = 'membership', issuerJob = 'membership',
        membership = true, membershipType = kind,
        image = src.image, tintMask = src.tintMask,
        price = src.price, validDays = src.validDays,
        photo = src.photo, fields = fields, auto = src.auto,
    }
end
copyMemberCard('party_card', 'party', 'party')
copyMemberCard('gang_card', 'gang', 'gang')

for id, row in pairs(Config.CardTemplates) do
    if type(id) == 'string' and id:sub(1, 5) == 'card_' and type(row) == 'table' and row.category == 'job' then
        row.layout = 'job_universal'
        row.jobCard = true
        row.image = 'universal_job_card.png'
        row.tintMask = 'universal_job_card_tint.png'
        if row.validDays == nil then row.validDays = 365 end
        -- The one worker card replaces these in the print menu. The template stays so old cards still open.
        if Config.CardTemplates.job_worker_card then
            row.printMenu = false
        end
    end
end

-- Same rule as boundJob: the recipient must hold this job, and the card is revoked when they leave.
local function jobFieldAllowed(tpl)
    if type(tpl) ~= 'table' then return false end
    if tpl.jobCard == true or tpl.jobManager == true or tpl.badgeWallet == true then return false end
    if tpl.category ~= 'job' and tpl.category ~= 'access' then return false end
    if type(tpl.issuerJob) ~= 'string' or tpl.issuerJob == '' then return false end
    if tpl.revokeOnJobLeave == false then return false end
    return true
end

for id, tpl in pairs(Config.CardTemplates) do
    if type(tpl) == 'table' and type(tpl.fields) == 'table' then
        for i = 1, #tpl.fields do
            local field = tpl.fields[i]
            if type(field) == 'table' and (field.type == 'jobselect' or field.source == 'gradeName') then
                if not jobFieldAllowed(tpl) then
                    error('NvJobGrade and NvJobSelect are only allowed on a job or access card that is revoked when the holder leaves: ' .. tostring(id))
                end
            end
            if type(field) == 'table' and field.fill == 'cardlevel' then
                if type(id) ~= 'string' or not id:match('^access_security_level_[1-6]$') then
                    error('NvJobLevel is only allowed on access_security_level_1 to access_security_level_6: ' .. tostring(id))
                end
            end
        end
    end
end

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
    personal_passport = {
        photo = { x = 0.522, y = 0.190, w = 0.152, h = 0.313 },
        fields = {
            { key = 'lastname', x = 0.692, y = 0.176, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'firstname', x = 0.692, y = 0.248, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'nationality', x = 0.692, y = 0.320, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'birthdate', x = 0.692, y = 0.392, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'sex', x = 0.692, y = 0.464, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'birthplace', x = 0.788, y = 0.464, size = 0.024, color = '#1A1A1A', align = 'left' },
            { key = 'mrz1', x = 0.529, y = 0.764, size = 0.032, color = '#1A1A1A', align = 'left' },
            { key = 'mrz2', x = 0.529, y = 0.820, size = 0.032, color = '#1A1A1A', align = 'left' },
        },
        auto = {
            issued = { x = 0.692, y = 0.535, size = 0.024, color = '#1A1A1A', align = 'left' },
            expires = { x = 0.692, y = 0.605, size = 0.024, color = '#1A1A1A', align = 'left' },
            serial = { x = 0.692, y = 0.675, size = 0.024, color = '#1A1A1A', align = 'left' },
        },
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
    personal_pensioner_card = {
        photo = { x = 0.062, y = 0.332, w = 0.152, h = 0.306 },
        -- Center of the name box is 0.202, 0.121. Same centred draw as the other cards.
        -- Claude: gold server name, the dark box hid the default #1A1A1A text.
        serverName = { box = { x = 0.042, y = 0.082, w = 0.320, h = 0.078 }, color = '#F2D27A', effect = 'shadow' },
        fields = {
            { key = 'firstname', x = 0.407, y = 0.362, size = 0.038, color = '#1A1A1A', align = 'left', bold = true },
            { key = 'lastname', x = 0.407, y = 0.434, size = 0.038, color = '#1A1A1A', align = 'left', bold = true },
            { key = 'status', x = 0.407, y = 0.507, size = 0.038, color = '#1A1A1A', align = 'left', bold = true },
            { key = 'expires', x = 0.407, y = 0.583, size = 0.038, color = '#1A1A1A', align = 'left', bold = true },
        },
        auto = { serial = { x = 0.472, y = 0.885, color = '#FFFFFF', bold = true } },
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
        -- SAHP and SWAT are optional badge sets. One job has one unit, so police stays LSPD.
        -- To use SAHP or SWAT art for police, replace the police unit above and keep the key 'police'.
    },
}

-- Other resources may read a document. They cannot change it.
-- A call from a resource that is not on this list returns nil and is logged once.
-- Job and access cards, and the badge wallet, are revoked on the next police
-- check when the holder no longer has that job. Set revokeOnJobLeave = false
-- on one template to keep that card.
Config.ExportAllowlist = { 'Nevera_Court' }

-- Show an official card to one nearby player. The item stays in the owner's inventory.
Config.ShowCard = {
    enabled            = true,
    distance           = 3.0,
    cooldown           = 5,
    autoClose          = 15,
    requireAccept      = false,
    anim               = { dict = 'paper_1_rcm_alt1-9', clip = 'player_one_dual-9', duration = 2500 },
    position           = 'corner', -- 'corner' (top right, small) or 'center'
    cornerAnchor       = 'top-right', -- 'top-right' | 'top-left' | 'bottom-right' | 'bottom-left' | 'left-center' | 'right-center'
    cornerOffset       = { top = 16, side = 2, bottom = 2 }, -- vh; top 16 = under ox_lib notifications
    cornerWidth        = 22,       -- card width in vh when in the corner
    expandedSize       = 35,       -- E enlarge: percent of screen width (25-90). Open stays the old size
    allowPlayerChoice  = true,     -- player may change it in laptop Settings
    expandKey          = 'E',      -- key that enlarges a corner card to the center (and back)
    cornerSeconds      = 8,        -- corner card closes by itself after this
    expandedMaxSeconds = 30,       -- enlarged card: timer stops, closes on ESC/click; hard limit for safety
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
-- Same Mission Row desk as the first-ID NPC. This ped stands a step aside so the two do not stack.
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
        { coords = vector4(442.3033, -977.8457, 29.69, 90.0), ped = 's_f_y_cop_01' },
    },
}
