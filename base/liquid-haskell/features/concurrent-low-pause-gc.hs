-- Run with GHC's concurrent non-moving low-pause GC:
--   ghc -O2 -threaded concurrent-low-pause-gc.hs && ./concurrent-low-pause-gc +RTS -N -xn
module ConcurrentLowPauseGc (Session (..)) where

import Control.Concurrent (forkIO, killThread, threadDelay)
import Data.IORef (modifyIORef', newIORef, readIORef)

data Session = Session !Int !String

main :: IO ()
main = do
  ticks <- newIORef (0 :: Int)
  worker <- forkIO (let loop = modifyIORef' ticks (+ 1) >> threadDelay 100 >> loop in loop)
  let total = sum [sid | i <- [1 .. 100000], let Session sid _ = Session i "session"]
  count <- readIORef ticks
  killThread worker
  print (total > 0, count >= 0)
