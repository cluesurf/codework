module ImmutabilityDefault (base, next) where

import Data.IORef (modifyIORef, newIORef, readIORef)

base :: Int
base = 10

next :: Int
next = base + 5

main :: IO ()
main = do
  counter <- newIORef (0 :: Int)
  modifyIORef counter (+ 1)
  modifyIORef counter (+ 1)
  count <- readIORef counter
  print (base, next, count)
