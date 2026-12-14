module PatternMatching (classifyScore) where

classifyScore :: Int -> String
classifyScore 100 = "perfect"
classifyScore score
  | score >= 80 && score <= 99 = "strong"
  | score >= 60 && score <= 79 = "passing"
  | otherwise                  = "retry"

main :: IO ()
main = do
  putStrLn (classifyScore 100)
  putStrLn (classifyScore 88)
  putStrLn (classifyScore 65)
  putStrLn (classifyScore 42)
