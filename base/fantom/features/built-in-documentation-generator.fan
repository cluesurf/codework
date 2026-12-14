// Generate API reference HTML with docApi = true via: fan build.fan

** Tax helpers documented for Fandoc HTML generation.
class Pricing {
  **
  ** Compute price including tax at the given fractional rate.
  ** - 'price': base amount before tax
  ** - 'rate': fractional tax rate
  ** - returns: total price with tax applied
  **
  static Float addTax(Float price, Float rate) {
    return price * (1.0f + rate)
  }

  static Void main() {
    echo(addTax(100.0f, 0.08f))
  }
}
