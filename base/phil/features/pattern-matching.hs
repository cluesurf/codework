module PatternMatching (classifyScore, samples) where

classifyScore :: Int -> String
classifyScore 100 = "perfect"
classifyScore score
  | score >= 80 && score <= 99 = "strong"
  | score >= 60 && score <= 79 = "passing"
  | otherwise = "retry"

samples :: [String]
samples = map classifyScore [100, 88, 65, 42]
