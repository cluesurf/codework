# Generate API reference HTML with: zap build doc
pub struct Pricing {
  @doc """
  Returns `price` increased by fractional tax `rate`.
  """
  pub fn add_tax(price :: f64, rate :: f64) -> f64 {
    price * (1.0 + rate)
  }
}
