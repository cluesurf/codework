module Tuples (pioneer, pioneerName, pioneerYear) where

pioneer :: (String, Int)
pioneer = ("Ada", 1843)

pioneerName :: String
pioneerName = fst pioneer

pioneerYear :: Int
pioneerYear = snd pioneer
