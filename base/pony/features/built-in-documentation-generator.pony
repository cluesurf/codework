// Generate API reference docs with: ponyc --docs . (or pony-doc)
primitive Pricing
  """
  Tax and pricing calculations.
  """
  fun add_tax(price: F64, rate: F64): F64 =>
    """
    Compute the tax-inclusive total for `price` at tax `rate`.

    Parameters:
    * `price`: Base price before tax.
    * `rate`: Fractional tax rate (for example `0.08` for 8%).
    """
    price * (1.0 + rate)

actor Main
  new create(env: Env) =>
    env.out.print(Pricing.add_tax(100.0, 0.08).string()) // 108
