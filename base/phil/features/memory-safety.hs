{-# LANGUAGE GADTs #-}
{-# LANGUAGE LinearTypes #-}

module MemorySafety (OwnedVec, newVec, borrowSum, pushOwned, vecLength, runSafe) where

data OwnedVec where
  OwnedVec :: [Int] -> OwnedVec

newVec :: [Int] -> OwnedVec
newVec = OwnedVec

borrowSum :: OwnedVec %1 -> (Int, OwnedVec)
borrowSum (OwnedVec xs) = (sum xs, OwnedVec xs)

pushOwned :: Int -> OwnedVec %1 -> OwnedVec
pushOwned v (OwnedVec xs) = OwnedVec (xs ++ [v])

vecLength :: OwnedVec %1 -> Int
vecLength (OwnedVec xs) = length xs

runSafe :: (Int, Int)
runSafe =
  case borrowSum (newVec [2, 4, 6]) of
    (total, owned) -> (total, vecLength (pushOwned 8 owned))
