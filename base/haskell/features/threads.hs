-- Compile with GHC's threaded runtime:
--   ghc -threaded threads.hs
module Threads (threadedSum) where

import Control.Concurrent (forkOS)
import Control.Concurrent.MVar (newEmptyMVar, putMVar, takeMVar)

threadedSum :: [Int] -> [Int] -> IO Int
threadedSum left right = do
  leftSlot <- newEmptyMVar
  rightSlot <- newEmptyMVar
  _ <- forkOS (putMVar leftSlot (sum left))
  _ <- forkOS (putMVar rightSlot (sum right))
  leftTotal <- takeMVar leftSlot
  rightTotal <- takeMVar rightSlot
  pure (leftTotal + rightTotal)

main :: IO ()
main = threadedSum [1, 2, 3] [4, 5, 6] >>= print
