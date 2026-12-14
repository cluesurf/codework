module HigherOrderFunctions (applyTwice) where

applyTwice :: (a -> a) -> a -> a
applyTwice fn value = fn (fn value)

main :: IO ()
main = do
  print (applyTwice (\x -> x + 3) 4)
  print (applyTwice (\x -> x * 2) 3)
