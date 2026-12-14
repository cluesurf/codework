module GenericTypes (firstOrDefault, firstInt, firstText) where

firstOrDefault :: [a] -> a -> a
firstOrDefault [] fallback = fallback
firstOrDefault (x : _) _ = x

firstInt :: Int
firstInt = firstOrDefault [10, 20] 0

firstText :: String
firstText = firstOrDefault [] "none"
