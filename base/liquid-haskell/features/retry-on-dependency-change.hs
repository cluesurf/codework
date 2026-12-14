module RetryOnDependencyChange (withdrawWhenReady, depositThenWithdraw) where

import Control.Concurrent (forkIO, threadDelay)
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

depositThenWithdraw :: Int -> Int -> IO Int
depositThenWithdraw deposit amount = do
  accountVar <- newTVarIO 0
  _ <- forkIO $ do
    threadDelay 10000
    atomically (writeTVar accountVar deposit)
  atomically (withdrawWhenReady accountVar amount)

main :: IO ()
main = depositThenWithdraw 50 30 >>= print
