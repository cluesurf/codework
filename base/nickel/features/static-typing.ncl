let line_total : Number -> Number -> Number = fun unit_price quantity =>
  unit_price * quantity
in
{
  total = line_total 15 3,
}
