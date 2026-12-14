let
  classify =
    temp:
    let
      tier =
        if temp >= 30 then
          "hot"
        else if temp >= 15 then
          "mild"
        else
          "cold";
    in
    tier;
in
assert classify 32 == "hot";
assert classify 20 == "mild";
assert classify 5 == "cold";
{
  inherit classify;
  hot = classify 32;
  mild = classify 20;
  cold = classify 5;
}
