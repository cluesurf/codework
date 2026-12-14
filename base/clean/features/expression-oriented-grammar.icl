module Main

import StdEnv

parityLabel :: Int -> String
parityLabel n = label
where
    label = if (n rem 2 == 0) "even" "odd"

Start :: (String, String)
Start = (parityLabel 8, parityLabel 7)
