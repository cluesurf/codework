let Labeled = type { label!: Str }
let Product = type { label!: Str, price!: Int }

let printLabel = fun(item: Labeled) -> Str do
  print(item.label)
  return(item.label)
end

let tea: Product = { label: "Tea", price: 5 }
printLabel(tea)
