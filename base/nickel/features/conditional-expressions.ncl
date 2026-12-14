let classify = fun temperature =>
  let tier =
    if temperature >= 30 then
      "hot"
    else if temperature >= 15 then
      "mild"
    else
      "cold"
  in
  tier
in
{
  hot = classify 32,
  mild = classify 20,
  cold = classify 5,
}
