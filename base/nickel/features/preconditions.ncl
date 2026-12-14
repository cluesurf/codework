let NonZero = std.contract.from_predicate (fun divisor =>
  std.is_number divisor && divisor != 0
)
in
let safe_div | Number -> NonZero -> Number = fun numerator denominator =>
  numerator / denominator
in
let guarded_div = fun numerator denominator =>
  if denominator != 0 then
    safe_div numerator denominator
  else
    0
in
{
  valid = safe_div 10 2,
  guarded_zero = guarded_div 10 0,
}
