module GenericTypes where

import Clash.Prelude

firstOrDefault :: [a] -> a -> a
firstOrDefault (x : _) _        = x
firstOrDefault []      fallback = fallback

intResult :: Int
intResult = firstOrDefault [10, 20] 0

strResult :: String
strResult = firstOrDefault [] "none"
