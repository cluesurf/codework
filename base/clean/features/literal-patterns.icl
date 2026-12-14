module Main

import StdEnv

httpLabel :: Int -> String
httpLabel 200 = "ok"
httpLabel 404 = "not found"
httpLabel 500 = "server error"
httpLabel _   = "other"

Start :: [String]
Start = map httpLabel [200, 404, 500, 418]
