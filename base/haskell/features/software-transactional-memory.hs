module SoftwareTransactionalMemory (atomicTransfer) where

import Control.Concurrent.STM (TVar, atomically, modifyTVar', newTVarIO, readTVar)

atomicTransfer :: TVar Int -> TVar Int -> Int -> IO (Int, Int)
atomicTransfer savings checking amount = atomically $ do
  modifyTVar' savings (subtract amount)
  modifyTVar' checking (+ amount)
  (,) <$> readTVar savings <*> readTVar checking

main :: IO ()
main = do
  savings <- newTVarIO 100
  checking <- newTVarIO 50
  atomicTransfer savings checking 30 >>= print
