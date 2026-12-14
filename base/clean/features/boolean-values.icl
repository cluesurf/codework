module Main

import StdEnv

isReady :: Bool
isReady = True

hasError :: Bool
hasError = False

// Clean rejects using an Int like 1 where Bool is required
Start :: (Bool, Bool)
Start = (isReady && not hasError, not isReady || hasError)
