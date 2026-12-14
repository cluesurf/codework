module BooleanValues where

import Clash.Prelude

isReady :: Bool
isReady = True

hasError :: Bool
hasError = False

canProceed :: Bool
canProceed = isReady && not hasError

blocked :: Bool
blocked = not isReady || hasError

-- Strict Bool type: using an integer like `1` as a Bool fails type checking.
