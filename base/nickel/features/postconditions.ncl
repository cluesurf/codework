let AbsResult = fun input =>
  std.contract.from_predicate (fun result =>
    std.is_number result && result >= 0 && (result == input || result == -input)
  )
in
let abs_val = fun input =>
  (if input < 0 then -input else input) | AbsResult input
in
{
  from_negative = abs_val (-7),
  from_positive = abs_val 4,
}
