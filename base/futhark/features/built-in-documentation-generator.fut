-- Generate browsable HTML API documentation with:
--   futhark doc built-in-documentation-generator.fut -o docs/

-- | Compute the tax-inclusive total for a base price and tax rate.
--
-- Calling `add_tax 100.0 0.08` returns `108.0`.
def add_tax (price: f64) (rate: f64) : f64 =
  price * (1.0 + rate)

entry main : f64 =
  add_tax 100.0 0.08
