module [Product, print_label]

Product : { label : Str, price : I64 }

# Open record `{ label : Str }*` accepts any record providing a `Str` field `label`.
print_label : { label : Str }* -> Str
print_label = |item|
    "Label is $(item.label)"

tea : Product
tea = { label: "Tea", price: 5 }

expect print_label(tea) == "Label is Tea"
