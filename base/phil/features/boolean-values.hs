module BooleanValues (isReady, hasError, canProceed, shouldStop, orderCheck) where

isReady :: Bool
isReady = True

hasError :: Bool
hasError = False

canProceed :: Bool
canProceed = isReady && not hasError

shouldStop :: Bool
shouldStop = not isReady || hasError

orderCheck :: Bool
orderCheck = False || (3 > (5 :: Int))

-- Integers cannot be used directly as booleans:
-- badFlag = if (1 :: Int) then "yes" else "no"
