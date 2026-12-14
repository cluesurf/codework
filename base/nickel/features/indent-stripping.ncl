let poem = m%"
    first
      second
  "%
in
{
  lines = std.string.split "\n" poem,
  starts_with_first = std.string.is_match "^first" poem,
}
