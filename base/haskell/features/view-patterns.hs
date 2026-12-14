{-# LANGUAGE ViewPatterns #-}
module ViewPatterns (lookupCount) where

lookupCount :: String -> [(String, Int)] -> Int
lookupCount key (lookup key -> Just count) = count
lookupCount _ _ = 0

main :: IO ()
main = do
  print (lookupCount "a" [("a", 5)])
  print (lookupCount "z" [("a", 5)])
