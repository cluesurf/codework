module GenericTypes (firstOrDefault, firstNumber, firstLabel) where

firstOrDefault :: [a] -> a -> a
firstOrDefault (x : _) _ = x
firstOrDefault [] fallback = fallback

firstNumber :: Int
firstNumber = firstOrDefault [10, 20] 0

firstLabel :: String
firstLabel = firstOrDefault [] "none"
