module ConditionalExpressions (classify, sampleTiers) where

classify :: Int -> String
classify temp =
  let tier =
        if temp >= 30
          then "hot"
          else if temp >= 15
            then "mild"
            else "cold"
   in tier

sampleTiers :: (String, String, String)
sampleTiers = (classify 32, classify 20, classify 5)
