# Nix branches over numeric ranges with expression-oriented conditional chains.
let
  classifyScore =
    score:
    if score == 100 then
      "perfect"
    else if score >= 80 && score <= 99 then
      "strong"
    else if score >= 60 && score <= 79 then
      "passing"
    else
      "retry";
in
assert classifyScore 100 == "perfect";
assert classifyScore 88 == "strong";
assert classifyScore 65 == "passing";
assert classifyScore 42 == "retry";
{
  inherit classifyScore;
}
