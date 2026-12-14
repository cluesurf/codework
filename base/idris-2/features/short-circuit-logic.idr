module ShortCircuitLogic

import Data.IORef

-- (&&) takes a Lazy Bool second argument, skipping division when divisor is 0.
safeDivides : Int -> Int -> Bool
safeDivides divisor dividend = divisor /= 0 && mod dividend divisor == 0

zeroDivCheck : Bool
zeroDivCheck = safeDivides 0 10

orShortCircuit : Bool -> Lazy (IO Bool) -> IO Bool
orShortCircuit True _ = pure True
orShortCircuit False rightAction = force rightAction

probeDemo : IO (Bool, Int)
probeDemo = do
  probeCount <- newIORef (the Int 0)
  let probeSideEffect : IO Bool
      probeSideEffect = do
        modifyIORef probeCount (+ 1)
        pure True
  outcome <- orShortCircuit True (delay probeSideEffect)
  count <- readIORef probeCount
  pure (outcome, count)
