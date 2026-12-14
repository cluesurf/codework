{-# OPTIONS_GHC -Werror=incomplete-uni-patterns #-}
module IrrefutablePatternChecks (sumPair) where

sumPair :: (Int, Int) -> Int
sumPair pair =
  let (x, y) = pair
   in x + y

-- Refutable patterns in let bindings fail under -Werror=incomplete-uni-patterns:
-- unsafeExtract :: Maybe Int -> Int
-- unsafeExtract opt = let Just value = opt in value

main :: IO ()
main = print (sumPair (2, 5))
