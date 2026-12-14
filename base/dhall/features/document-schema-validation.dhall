-- Static record types validate configuration documents at typecheck time.
let Invoice = { id : Text, items : List Natural }

let validInvoice
    : Invoice
    = { id = "INV-2026-01", items = [ 120, 45, 30 ] }

let hasItems
    : Bool
    = Natural/isZero (List/length Natural validInvoice.items) == False

let _ = assert : hasItems === True

-- Missing required id or non-numeric item fails schema typechecking:
-- let missingId : Invoice = { items = [ 120 ] }
-- let badItem   : Invoice = { id = "INV-2", items = [ "ten" ] }

in  { Invoice, validInvoice, hasItems }
