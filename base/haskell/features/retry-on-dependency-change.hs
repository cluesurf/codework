module RetryOnDependencyChange (withdrawWhenReady) where

import Control.Concurrent (forkIO)
import Control.Concurrent.STM (STM, TVar, atomically, newTVarIO, readTVar, retry, writeTVar)

withdrawWhenReady :: TVar Int -> Int -> STM Int
withdrawWhenReady accountVar amount = do
  balance <- readTVar accountVar
  if balance < amount
    then retry
    else do
      let remaining = balance - amount
      writeTVar accountVar remaining
      pure remaining

main :: IO ()
main = do
  account <- newTVarIO 0
  _ <- forkIO (atomically (writeTVar account 50))
  remaining <- atomically (withdrawWhenReady account 30)
  print remaining
