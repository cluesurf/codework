///|
/// Computes the tax-inclusive price for a base amount and tax rate.
/// Generate API documentation with: `moon doc`
pub fn add_tax(price : Double, rate : Double) -> Double {
  price * (1.0 + rate)
}

fn main {
  println(add_tax(100.0, 0.08))
}
