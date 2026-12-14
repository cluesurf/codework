let parse_positive = fun text =>
  let parsed = std.string.to_number text in
  if parsed > 0 then
    parsed
  else
    std.fail_with "expected a positive integer"
in
let safe_positive = fun text =>
  if std.string.is_match "^[1-9][0-9]*$" text then
    parse_positive text
  else
    0
in
{
  valid = safe_positive "12",
  fallback = safe_positive "-4",
}
