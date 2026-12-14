let capitalize = fun word =>
  let chars = std.string.characters word in
  let head = std.array.first chars |> std.string.uppercase in
  let tail = std.array.drop_first chars |> std.string.join "" in
  head ++ tail
in
let normalize_name = fun raw =>
  raw
  |> std.string.trim
  |> std.string.split " "
  |> std.array.filter (fun word => std.string.length word > 0)
  |> std.array.map capitalize
  |> std.string.join " "
in
{
  normalized = " ada lovelace " |> normalize_name,
}
