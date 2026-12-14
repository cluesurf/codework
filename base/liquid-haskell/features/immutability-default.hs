module ImmutabilityDefault (base, next) where

import Data.IORef (modifyIORef', newIORef, readIORef)

{-@ base :: { v:Int | v == 10 } @-}
base :: Int
base = 10

{-@ next :: { v:Int | v == 15 } @-}
next :: Int
next = base + 5

main :: IO ()
main = do
  counter <- newIORef (0 :: Int)
  modifyIORef' counter (+ 1)
  modifyIORef' counter (+ 1)
  count <- readIORef counter
  print (base, next, count)
