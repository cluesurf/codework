module ConditionalExpressions (classify) where

classify :: Int -> String
classify temp =
  let tier =
        if temp >= 30
          then "hot"
          else
            if temp >= 15
              then "mild"
              else "cold"
   in tier

main :: IO ()
main = do
  putStrLn (classify 32)
  putStrLn (classify 20)
  putStrLn (classify 5)
