module ShortCircuitLogic (safeDivides, shortCircuitOr, runCheck) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef)

safeDivides :: Int -> Int -> Bool
safeDivides divisor dividend =
  divisor /= 0 && (dividend `mod` divisor == 0)

probeSideEffect :: IORef Int -> IO Bool
probeSideEffect probeCount = do
  modifyIORef' probeCount (+ 1)
  pure True

shortCircuitOr :: Bool -> IO Bool -> IO Bool
shortCircuitOr True _ = pure True
shortCircuitOr False rightAction = rightAction

runCheck :: IO (Bool, Bool, Int)
runCheck = do
  probeCount <- newIORef (0 :: Int)
  let zeroSafe = safeDivides 0 10
  orOutcome <- shortCircuitOr True (probeSideEffect probeCount)
  count <- readIORef probeCount
  pure (zeroSafe, orOutcome, count)
