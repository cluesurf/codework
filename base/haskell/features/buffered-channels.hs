module BufferedChannels (sendAndDrainBuffered) where

import Control.Concurrent.STM (atomically)
import Control.Concurrent.STM.TBQueue (newTBQueueIO, readTBQueue, writeTBQueue)

sendAndDrainBuffered :: IO [Int]
sendAndDrainBuffered = do
  queue <- newTBQueueIO 2
  atomically $ do
    writeTBQueue queue 10
    writeTBQueue queue 20
  first <- atomically (readTBQueue queue)
  second <- atomically (readTBQueue queue)
  pure [first, second]

main :: IO ()
main = sendAndDrainBuffered >>= print
