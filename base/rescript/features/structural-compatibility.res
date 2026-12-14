let printLabel = (item: {.. "label": string}): string =>
  "Label is " ++ item["label"]

let product = {
  "label": "Tea",
  "price": 5,
}

let output = printLabel(product)
assert(output == "Label is Tea")
Console.log(output)
