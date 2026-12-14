module Channels (channelRoundTrip) where

import Control.Concurrent (forkIO)
import Control.Concurrent.Chan (newChan, readChan, writeChan)

channelRoundTrip :: Int -> IO Int
channelRoundTrip value = do
  channel <- newChan
  _ <- forkIO (writeChan channel value)
  received <- readChan channel
  pure (received * 2)

main :: IO ()
main = channelRoundTrip 21 >>= print
