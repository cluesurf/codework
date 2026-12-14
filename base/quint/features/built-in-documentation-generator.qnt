module pricing {
  /// Adds a percentage tax rate to a whole-cent base price.
  /// Generate API reference markdown with: quint docs built-in-documentation-generator.qnt
  pure def addTax(price: int, ratePercent: int): int =
    price + (price * ratePercent) / 100

  run addTaxTest = assert(addTax(200, 10) == 220)
}
