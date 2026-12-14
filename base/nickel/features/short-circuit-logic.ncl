let safe_divides = fun divisor dividend =>
  divisor != 0 && (dividend % divisor == 0)
in
{
  zero_divisor = safe_divides 0 10,
  exact_divisor = safe_divides 2 10,
  skipped_right = true || (std.fail_with "never evaluated"),
}
