module Narrowing (invert, solveFor) where

invert :: Bool -> Bool
invert True  = False
invert False = True

solveFor :: Bool -> Bool
solveFor expected | invert x =:= expected = x
  where x free

main :: IO ()
main = do
  print (solveFor True)
  print (solveFor False)
