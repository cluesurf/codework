{-# LANGUAGE BangPatterns #-}
-- Run across CPU cores with GHC's work-stealing runtime scheduler:
--   ghc -threaded -O2 work-stealing-task-scheduler.hs && ./work-stealing-task-scheduler +RTS -N
module WorkStealingTaskScheduler (sumSquaresParallel) where

import Control.Concurrent (forkIO)
import Control.Concurrent.MVar (newEmptyMVar, putMVar, takeMVar)

sumSquaresParallel :: Int -> IO Int
sumSquaresParallel count = do
  slots <- mapM spawnSquare [1 .. count]
  results <- mapM takeMVar slots
  pure (sum results)
  where
    spawnSquare n = do
      slot <- newEmptyMVar
      _ <- forkIO (let !squared = n * n in putMVar slot squared)
      pure slot

main :: IO ()
main = do
  sumSquaresParallel 16 >>= print
  sumSquaresParallel 4 >>= print
