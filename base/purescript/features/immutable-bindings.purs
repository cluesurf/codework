module ImmutableBindings (port, nextPort, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

port :: Int
port = 8080

nextPort :: Int
nextPort = port + 1

-- Reassigning an immutable binding is a compile error:
-- port = 9090

main :: Effect Unit
main = do
  logShow port
  logShow nextPort
