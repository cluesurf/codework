# Requires the standard Hex package `{:decimal, "~> 2.1"}`.
defmodule DecimalArithmetic do
  def exact_totals do
    sum = Decimal.add(Decimal.new("0.1"), Decimal.new("0.2"))
    matches_exact = Decimal.equal?(sum, Decimal.new("0.3"))
    subtotal = Decimal.mult(Decimal.new("19.99"), Decimal.new("3"))
    {matches_exact, Decimal.to_string(subtotal)}
  end
end
