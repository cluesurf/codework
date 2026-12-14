--!strict
type Labeled = {
  read label: string,
}

type Product = {
  label: string,
  price: number,
}

local function printLabel(item: Labeled): string
  return `Label is {item.label}`
end

local tea: Product = { label = "Tea", price = 5 }
local output = printLabel(tea)
assert(output == "Label is Tea")
print(output)
