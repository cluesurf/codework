protocol LabeledProtocol:
    label: str

schema Product:
    label: str
    price: int

printLabel = lambda item: {str:any} -> str {
    "Label is ${item.label}"
}

tea = Product { label = "Tea", price = 5 }
assert printLabel(tea) == "Label is Tea"
