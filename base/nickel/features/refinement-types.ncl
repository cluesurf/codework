let NonZero = std.contract.from_predicate (fun value =>
  std.is_number value && value % 1 == 0 && value != 0
)
in
let divide | Number -> NonZero -> Number = fun numerator denominator =>
  numerator / denominator
in
{
  quotient = divide 20 4,
  # Evaluating `divide 20 0` fails with a NonZero contract violation.
}
