// Generate browsable HTML reference docs with `mint docs`.
module Pricing {
  /* Adds the given tax rate to a base price and returns the total. */
  fun addTax (price : Number, rate : Number) : Number {
    price + price * rate
  }
}
