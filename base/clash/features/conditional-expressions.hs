module ConditionalExpressions where

import Clash.Prelude

classifyTemp :: Int -> String
classifyTemp temp =
  let tier =
        if temp >= 30
          then "hot"
          else if temp >= 15
            then "mild"
            else "cold"
  in tier

sample :: String
sample = classifyTemp 22
