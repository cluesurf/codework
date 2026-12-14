module SignificantIndentation (classifySign) where

classifySign :: Int -> String
classifySign n =
  case compare n 0 of
    GT -> "positive"
    EQ -> "zero"
    LT -> "negative"

main :: IO ()
main = do
  putStrLn (classifySign 5)
  putStrLn (classifySign 0)
  putStrLn (classifySign (-2))
