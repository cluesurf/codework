module HigherOrderFunctions (applyTwice, sampleResults) where

applyTwice :: (Int -> Int) -> Int -> Int
applyTwice fn value = fn (fn value)

sampleResults :: (Int, Int)
sampleResults =
  ( applyTwice (\x -> x + 3) 4
  , applyTwice (\x -> x * 2) 3
  )
