-- NextGen ox_inventory only. Paste into nextgenfivem/config/item-buttons.lua
-- inside ItemButtonsConfig.
--
-- The icon file is nevera_show.svg. Put it in:
--   ox_inventory/web/build/icons/nevera_show.svg
-- The label is a translation key. Add it to the inventory locale:
--   config_btn_nevera_show = 'Show'
-- Do not add a buttons = { } block on the item itself. NextGen draws this button.

{
    id = 'nevera_show_document',
    label = 'config_btn_nevera_show',
    icon = 'nevera_show',
    items = { 'document_business_card', 'document_medium', 'printed_a4' },
    trigger = {
        type = 'client-event',
        event = 'nevera_documents:cl:showSlot',
    },
    playerOnly = true,
    showOnHeld = false,
},
