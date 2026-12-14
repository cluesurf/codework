module Channels

import System.Concurrency

channelRoundTrip : IO Int
channelRoundTrip = do
  chan <- makeChannel {a = Int}
  _ <- fork (channelPut chan 21)
  received <- channelGet chan
  pure (received * 2)
