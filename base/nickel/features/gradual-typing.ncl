# Untyped dynamic helper returning either a Number or a String.
let load_raw = fun flag =>
  if flag then 21 else "bad"
in
# Statically typed function enforced via runtime contract at the boundary.
let double_count : Number -> Number = fun count =>
  count * 2
in
{
  valid = double_count (load_raw true),
  # Calling `double_count (load_raw false)` raises a Number contract violation at the boundary.
}
