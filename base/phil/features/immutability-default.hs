module ImmutabilityDefault (base, next, runCounter) where

import Data.IORef (modifyIORef', newIORef, readIORef)

base :: Int
base = 10

next :: Int
next = base + 5

runCounter :: IO (Int, Int, Int)
runCounter = do
  countRef <- newIORef (0 :: Int)
  modifyIORef' countRef (+ 1)
  modifyIORef' countRef (+ 1)
  count <- readIORef countRef
  pure (base, next, count)
