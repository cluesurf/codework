{-# LANGUAGE RankNTypes #-}

module HigherRankTypes (applyToBoth) where

applyToBoth :: (forall a. [a] -> Int) -> [Int] -> [String] -> (Int, Int)
applyToBoth transform numbers wordsList = (transform numbers, transform wordsList)

-- Passing a monomorphic intOnlyLength :: [Int] -> Int is rejected at compile time.

main :: IO ()
main = print (applyToBoth length [1, 2, 3] ["a", "b"])
