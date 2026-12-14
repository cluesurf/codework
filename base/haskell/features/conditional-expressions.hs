module ConditionalExpressions (classify) where

classify :: Int -> String
classify temperature =
  let tier =
        if temperature >= 30
          then "hot"
          else if temperature >= 15
            then "mild"
            else "cold"
   in tier

main :: IO ()
main = do
  putStrLn (classify 32)
  putStrLn (classify 20)
  putStrLn (classify 5)
