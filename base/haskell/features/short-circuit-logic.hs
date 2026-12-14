module ShortCircuitLogic (safeDivides, orM) where

import Data.IORef (IORef, modifyIORef', newIORef, readIORef)

safeDivides :: Int -> Int -> Bool
safeDivides divisor dividend = divisor /= 0 && (dividend `mod` divisor == 0)

orM :: Monad m => m Bool -> m Bool -> m Bool
orM left right = do
  first <- left
  if first then pure True else right

probeSideEffect :: IORef Int -> IO Bool
probeSideEffect counter = modifyIORef' counter (+ 1) >> pure True

main :: IO ()
main = do
  print (safeDivides 0 10)
  print (True || error "right operand skipped")
  probeCount <- newIORef 0
  outcome <- pure True `orM` probeSideEffect probeCount
  count <- readIORef probeCount
  print (outcome, count)
