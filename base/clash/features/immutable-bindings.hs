module ImmutableBindings where

import Clash.Prelude

port :: Unsigned 16
port = 8080

nextPort :: Unsigned 16
nextPort = port + 1

-- Reassigning `port = 9090` in the same scope is rejected at compile time:
-- Multiple declarations of 'port'.
ports :: (Unsigned 16, Unsigned 16)
ports = (port, nextPort)
