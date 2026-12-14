local classify(temperature) =
  local tier =
    if temperature >= 30 then 'hot'
    else if temperature >= 15 then 'mild'
    else 'cold';
  tier;

{
  classify:: classify,
  hot: classify(32),     // "hot"
  mild: classify(20),    // "mild"
  cold: classify(5),     // "cold"
}
