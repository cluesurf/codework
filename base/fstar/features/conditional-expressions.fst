module ConditionalExpressions

let classify (temp : int) : string =
  let tier =
    if temp >= 30 then "hot"
    else if temp >= 15 then "mild"
    else "cold"
  in
  tier

let verify_tiers () : Lemma
  (classify 32 == "hot" /\
   classify 20 == "mild" /\
   classify 5 == "cold") = ()
