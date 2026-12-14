-- Structural record projection .(HasLabel) adapts any record with label : Text.
let HasLabel = { label : Text }

let Product = { label : Text, price : Natural }

let printLabel
    : HasLabel -> Text
    = \(item : HasLabel) -> "Label is ${item.label}"

let tea
    : Product
    = { label = "Tea", price = 5 }

let formatted = printLabel tea.(HasLabel)

let _ = assert : formatted === "Label is Tea"

in  { HasLabel, Product, printLabel, formatted }
