fun classify (temperature : int) : string =
  let
    val tier =
      if temperature >= 30 then "hot"
      else if temperature >= 15 then "mild"
      else "cold"
  in
    tier
  end

val hot = classify 32
val mild = classify 20
val cold = classify 5
val checked = (hot = "hot") andalso (mild = "mild") andalso (cold = "cold")
