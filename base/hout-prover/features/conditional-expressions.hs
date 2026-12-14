classifyTemp :: Int -> String
classifyTemp temp = tier
  where
    tier =
      if temp >= 30
        then "hot"
        else if temp >= 15 then "mild" else "cold"

main :: IO ()
main = print (classifyTemp 32, classifyTemp 20, classifyTemp 5)
