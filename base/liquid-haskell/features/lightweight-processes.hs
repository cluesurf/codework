module LightweightProcesses (sumSpawnedProducts) where

import Control.Concurrent (forkIO)
import Control.Concurrent.Chan (newChan, readChan, writeChan)

sumSpawnedProducts :: IO Int
sumSpawnedProducts = do
  inbox <- newChan
  _ <- forkIO (writeChan inbox (6 * 7))
  _ <- forkIO (writeChan inbox (3 * 5))
  first <- readChan inbox
  second <- readChan inbox
  pure (first + second)

main :: IO ()
main = sumSpawnedProducts >>= print
