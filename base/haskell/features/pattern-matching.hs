module PatternMatching (classifyScore) where

classifyScore :: Int -> String
classifyScore 100 = "perfect"
classifyScore score
  | score >= 80 = "strong"
  | score >= 60 = "passing"
  | otherwise = "retry"
