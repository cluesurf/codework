module ConditionalExpressions

classify : Int -> String
classify temp =
  let tier =
        if temp >= 30
          then "hot"
          else if temp >= 15
            then "mild"
            else "cold"
  in tier

hotTier : String
hotTier = classify 32

mildTier : String
mildTier = classify 20

coldTier : String
coldTier = classify 5
