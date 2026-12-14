module Main

import StdEnv

classifyScore :: Int -> String
classifyScore score = case score of
    100             -> "perfect"
    s | s >= 80     -> "strong"
      | s >= 60     -> "passing"
    _               -> "retry"

Start :: [String]
Start = map classifyScore [100, 88, 65, 42]
