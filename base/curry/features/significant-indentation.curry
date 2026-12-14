module SignificantIndentation (classifySign) where

classifySign :: Int -> String
classifySign n =
  if n > 0
    then "positive"
    else
      if n == 0
        then "zero"
        else "negative"

main :: IO ()
main = do
  putStrLn (classifySign 5)
  putStrLn (classifySign 0)
  putStrLn (classifySign (-2))
