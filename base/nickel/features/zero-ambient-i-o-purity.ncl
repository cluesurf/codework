# Nickel exposes zero filesystem, clock, or environment I/O primitives.
let normalize_name : String -> String = fun text =>
  text
  |> std.string.trim
  |> std.string.lowercase
in
{
  normalized = normalize_name " Ada ",
}
