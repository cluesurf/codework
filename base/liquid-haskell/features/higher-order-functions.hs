module HigherOrderFunctions (applyTwice) where

applyTwice :: (a -> a) -> a -> a
applyTwice f value = f (f value)

main :: IO ()
main = do
  print (applyTwice (\x -> x + 3) (4 :: Int))
  print (applyTwice (\x -> x * 2) (3 :: Int))
