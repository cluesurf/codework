// Generate HTML API reference docs with: groovydoc -d docs Pricing.groovy

/**
 * Adds a percentage tax rate to a base price.
 *
 * @param price base price before tax
 * @param rate tax rate as a decimal fraction (for example 0.08)
 * @return total price including tax
 */
BigDecimal addTax(BigDecimal price, BigDecimal rate) {
    return price * (1.0 + rate)
}

assert addTax(100.0, 0.08) == 108.000
println addTax(100.0, 0.08)
