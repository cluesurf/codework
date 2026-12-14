module ShortCircuitLogic (safeDivides) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef)
import System.IO.Unsafe (unsafePerformIO)

-- Liquid Haskell verifies divisor /= 0 holds before evaluating mod.
{-@ safeDivides :: Int -> Int -> Bool @-}
safeDivides :: Int -> Int -> Bool
safeDivides divisor dividend = divisor /= 0 && dividend `mod` divisor == 0

{-# NOINLINE probeSideEffect #-}
probeSideEffect :: IORef Int -> Bool
probeSideEffect probeCount = unsafePerformIO $ do
  modifyIORef' probeCount (+ 1)
  pure True

main :: IO ()
main = do
  probeCount <- newIORef 0
  print (safeDivides 0 10)
  print (True || probeSideEffect probeCount)
  readIORef probeCount >>= print
