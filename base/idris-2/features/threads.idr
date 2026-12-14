module Threads

import Data.IORef
import System.Concurrency

threadedSum : List Int -> List Int -> IO Int
threadedSum left right = do
  leftSlot <- newIORef (the Int 0)
  rightSlot <- newIORef (the Int 0)
  leftThread <- fork (writeIORef leftSlot (sum left))
  rightThread <- fork (writeIORef rightSlot (sum right))
  threadWait leftThread
  threadWait rightThread
  leftTotal <- readIORef leftSlot
  rightTotal <- readIORef rightSlot
  pure (leftTotal + rightTotal)

runThreadedSum : IO Int
runThreadedSum = threadedSum [1, 2, 3] [4, 5, 6]
