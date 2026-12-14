classify-temp : (Int) ->{} Text
classify-temp(temp) = {
  let tier = if temp >= 30 then "hot" else if temp >= 15 then "mild" else "cold"
  tier
}
