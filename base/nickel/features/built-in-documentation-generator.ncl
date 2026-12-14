# Generate Markdown API reference with: `nickel doc built-in-documentation-generator.ncl`
{
  add_tax
    | Number -> Number -> Number
    | doc m%"
      Compute the tax-inclusive total from base `price` and fractional `rate`.
    "%
    = fun price rate => price * (1 + rate),

  sample = add_tax 100 0.08,
}
