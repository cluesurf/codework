let format_summary : { name : String, score : Number } -> String = fun entry =>
  "%{entry.name}: %{std.to_string entry.score}"
in
{
  summary = format_summary { name = "Ada", score = 95 },
}
