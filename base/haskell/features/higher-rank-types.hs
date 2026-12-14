{-# LANGUAGE RankNTypes #-}
module HigherRankTypes (applyToBoth) where

applyToBoth :: (forall a. [a] -> Int) -> [Int] -> [String] -> (Int, Int)
applyToBoth transform numbers wordsList = (transform numbers, transform wordsList)

main :: IO ()
main = print (applyToBoth length [1, 2, 3] ["a", "b"])
