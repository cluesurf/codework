module OptionalSemicolons (sumPair) where

sumPair :: Int -> Int -> Int
sumPair a b =
  let left = a + 1
      right = b + 1
   in left + right

-- Equivalent form with explicit optional separators:
sumPairExplicit :: Int -> Int -> Int
sumPairExplicit a b =
  let { left = a + 1; right = b + 1 }
   in left + right

checkPairs :: (Int, Int)
checkPairs = (sumPair 3 4, sumPair 0 0)
