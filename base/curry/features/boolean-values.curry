module BooleanValues (isReady, hasError, canStart, blocked) where

isReady :: Bool
isReady = True

hasError :: Bool
hasError = False

canStart :: Bool
canStart = isReady && not hasError

blocked :: Bool
blocked = not isReady || hasError || (3 > 5)

-- Integers are not booleans; `if 1 then "yes" else "no"` is a type error.
main :: IO ()
main = print (canStart, blocked)
