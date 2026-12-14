// Generate DocC API site: swift package generate-documentation
/// Adds tax to a base price.
///
/// - Parameters:
///   - price: Base price before tax.
///   - rate: Fractional tax rate.
/// - Returns: Total price including tax.
public func addTax(price: Double, rate: Double) -> Double {
    price * (1.0 + rate)
}

print(addTax(price: 100.0, rate: 0.08))
