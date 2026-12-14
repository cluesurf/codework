{-# LANGUAGE RankNTypes #-}
module HigherRankTypes where

import Clash.Prelude
import qualified Prelude as P

applyToBoth :: (forall a. [a] -> Int) -> [Int] -> [String] -> (Int, Int)
applyToBoth transform numbers wordsList = (transform numbers, transform wordsList)

counts :: (Int, Int)
counts = applyToBoth P.length [1, 2, 3] ["a", "b"]
