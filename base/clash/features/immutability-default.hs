module ImmutabilityDefault where

import Clash.Prelude
import Data.IORef (modifyIORef', newIORef, readIORef)

base :: Int
base = 10

next :: Int
next = base + 5

runCounter :: IO Int
runCounter = do
  counter <- newIORef (0 :: Int)
  modifyIORef' counter (+ 1)
  modifyIORef' counter (+ 1)
  readIORef counter
