{-# LANGUAGE ViewPatterns #-}

module ViewPatterns (lookupCount) where

lookupCount :: String -> [(String, Int)] -> Int
lookupCount key (lookup key -> Just n) = n
lookupCount _   _                      = 0

main :: IO ()
main = do
  let counts = [("a", 5)]
  print (lookupCount "a" counts)
  print (lookupCount "z" counts)
