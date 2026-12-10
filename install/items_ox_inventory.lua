-- Paste into ox_inventory/data/items.lua. Labels are English.
-- Do not replace document_a4. That item belongs to Nevera_Court.

['printer_small']          = { label = 'Small printer',          weight = 3000,  stack = false, close = true, consume = 0, client = { image = 'printer_small.png',  export = 'nevera_documents.usePrinter' } },
['printer_medium']         = { label = 'Laser printer',          weight = 8000,  stack = false, close = true, consume = 0, client = { image = 'printer_medium.png', export = 'nevera_documents.usePrinter' } },
['printer_large']          = { label = 'Copier',                 weight = 20000, stack = false, close = true, consume = 0, client = { image = 'printer_large.png',  export = 'nevera_documents.usePrinter' } },
['paper_a4']               = { label = 'A4 paper (50 sheets)',  weight = 250,  stack = true,  close = true, client = { image = 'paper_a4.png' } },
['toner_small_bw']         = { label = 'Toner, small (B/W)',     weight = 400,   stack = true,  close = true, client = { image = 'toner_small_bw.png' } },
['toner_small_color']      = { label = 'Toner, small (colour)',  weight = 450,   stack = true,  close = true, client = { image = 'toner_small_color.png' } },
['toner_medium_bw']        = { label = 'Toner, medium (B/W)',    weight = 800,   stack = true,  close = true, client = { image = 'toner_medium_bw.png' } },
['toner_medium_color']     = { label = 'Toner, medium (colour)', weight = 900,   stack = true,  close = true, client = { image = 'toner_medium_color.png' } },
['toner_large_bw']         = { label = 'Toner, large (B/W)',     weight = 1400,  stack = true,  close = true, client = { image = 'toner_large_bw.png' } },
['toner_large_color']      = { label = 'Toner, large (colour)',  weight = 1600,  stack = true,  close = true, client = { image = 'toner_large_color.png' } },
['document_business_card'] = { label = 'Business card',          weight = 10,    stack = false, close = true, client = { image = 'business_document_card.png', export = 'nevera_documents.viewDocument' } },
['document_medium']        = { label = 'Document (A5)',          weight = 20,    stack = false, close = true, client = { image = 'document_medium.png',        export = 'nevera_documents.viewDocument' } },
['printed_a4']             = { label = 'Printed page (A4)',      weight = 30,    stack = false, close = true, consume = 0, description = 'A plain print. Not a court document.', client = { image = 'printed_a4.png', export = 'nevera_documents.viewDocument' } },
['documents_laptop']       = { label = 'Documents Laptop',       weight = 2000,  stack = false, close = true, consume = 0, client = { image = 'documents_laptop.png', export = 'nevera_documents.useLaptop' } },
