let
  formatSummary = entry: "${entry.name}: ${toString entry.score}";
  summary = formatSummary {
    name = "Ada";
    score = 95;
  };
in
assert summary == "Ada: 95";
{
  inherit formatSummary summary;
}
