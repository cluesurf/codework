module BooleanValues (isReady, hasError) where

isReady :: Bool
isReady = True

hasError :: Bool
hasError = False

-- Using an Int such as 1 where Bool is required is a static type error.

main :: IO ()
main = do
  print (isReady && not hasError)
  print (not isReady || hasError)
  print (False || (3 > (5 :: Int)))
