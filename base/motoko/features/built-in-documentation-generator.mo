// Generate HTML and Markdown API docs from `///` comments with:
//   mo-doc --source src --output docs
module {
  /// Computes the tax-inclusive total for a base price.
  ///
  /// Parameters:
  /// - `price`: Base item price before tax.
  /// - `rate`: Fractional tax rate (for example `0.08`).
  ///
  /// Returns: The price plus computed tax.
  public func addTax(price : Float, rate : Float) : Float {
    price * (1.0 + rate)
  };
};
