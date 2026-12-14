module BooleanValues (isReady, hasError, canProceed, blocked) where

isReady :: Bool
isReady = True

hasError :: Bool
hasError = False

canProceed :: Bool
canProceed = isReady && not hasError

blocked :: Bool
blocked = not isReady || hasError

-- Integers cannot be used where Bool is required:
-- invalid = if (1 :: Int) then "yes" else "no"

main :: IO ()
main = print (canProceed, blocked, False || (3 > (5 :: Int)))
