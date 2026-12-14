module LiteralPatterns where

import Clash.Prelude

httpLabel :: Int -> String
httpLabel 200 = "ok"
httpLabel 404 = "not found"
httpLabel 500 = "server error"
httpLabel _   = "other"

samples :: (String, String, String, String)
samples = (httpLabel 200, httpLabel 404, httpLabel 500, httpLabel 418)
