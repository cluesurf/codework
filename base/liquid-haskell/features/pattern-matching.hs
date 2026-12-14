module PatternMatching (classifyScore) where

classifyScore :: Int -> String
classifyScore score =
  case score of
    100                      -> "perfect"
    s | s >= 80 && s <= 99   -> "strong"
    s | s >= 60 && s <= 79   -> "passing"
    _                        -> "retry"

main :: IO ()
main = do
  putStrLn (classifyScore 100)
  putStrLn (classifyScore 88)
  putStrLn (classifyScore 65)
  putStrLn (classifyScore 42)
