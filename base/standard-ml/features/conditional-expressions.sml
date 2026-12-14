fun classify temp =
  let
    val tier =
      if temp >= 30 then "hot"
      else if temp >= 15 then "mild"
      else "cold"
  in
    tier
  end

val () =
  print (
    classify 32 ^ ", " ^
    classify 20 ^ ", " ^
    classify 5 ^ "\n"
  )
