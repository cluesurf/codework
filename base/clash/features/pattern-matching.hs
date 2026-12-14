module PatternMatching where

import Clash.Prelude

classifyScore :: Int -> String
classifyScore 100 = "perfect"
classifyScore s
  | s >= 80 && s <= 99 = "strong"
  | s >= 60 && s <= 79 = "passing"
  | otherwise          = "retry"

samples :: (String, String, String, String)
samples = (classifyScore 100, classifyScore 88, classifyScore 65, classifyScore 42)
