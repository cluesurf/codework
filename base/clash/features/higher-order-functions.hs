module HigherOrderFunctions where

import Clash.Prelude

applyTwice :: (a -> a) -> a -> a
applyTwice fn value = fn (fn value)

result :: Int
result = applyTwice (\x -> x + 3) 4
