module Main

import StdEnv

safeDivides :: Int Int -> Bool
safeDivides divisor dividend = divisor <> 0 && dividend rem divisor == 0

probeSideEffect :: Bool
probeSideEffect = abort "right operand should not be evaluated"

Start :: (Bool, Bool)
Start = (safeDivides 0 10, True || probeSideEffect)
