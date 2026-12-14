type product = {label: [3]u8, price: i64}
type catalog_item = {label: [3]u8, price: i64}

def format_label (item: catalog_item) : []u8 =
  "Label is " ++ item.label

entry main : []u8 =
  let tea : product = {label = "Tea", price = 5}
  -- Records are structurally typed, so `product` satisfies `catalog_item`.
  in format_label tea
