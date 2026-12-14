// Generate browsable HTML API docs: koka --html built-in-documentation-generator.kk
import std/num/float64

// Computes the total price after applying a fractional tax rate.
// Parameters:
// - `price`: base amount before tax.
// - `rate`: fractional tax rate (for example `0.08` for 8%).
pub fun add-tax(price : float64, rate : float64) : float64
  price * (1.0 + rate)

pub fun main()
  println(add-tax(100.0, 0.08).show)
