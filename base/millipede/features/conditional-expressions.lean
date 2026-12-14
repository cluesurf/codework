def temperatureTier (temp : Int) : String :=
  let tier :=
    if temp >= 30 then "hot"
    else if temp >= 15 then "mild"
    else "cold"
  tier

#eval [32, 20, 8].map temperatureTier
