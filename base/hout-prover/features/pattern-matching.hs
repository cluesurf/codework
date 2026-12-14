classifyScore :: Int -> String
classifyScore score = case score of
  100 -> "perfect"
  n | n >= 80 && n <= 99 -> "strong"
  n | n >= 60 && n <= 79 -> "passing"
  _ -> "retry"

main :: IO ()
main = print (map classifyScore [100, 88, 65, 42])
