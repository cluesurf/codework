module structural_compatibility {
  type Product = { label: str, price: int }

  pure def readLabel(item: { label: str | r }): str = item.label

  pure val tea: Product = { label: "Tea", price: 5 }

  run structuralTest = assert(readLabel(tea) == "Tea")
}
