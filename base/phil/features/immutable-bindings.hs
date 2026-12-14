module ImmutableBindings (port, nextPort) where

port :: Int
port = 8080

nextPort :: Int
nextPort = port + 1

-- Reassigning an immutable binding is rejected at compile time:
-- port = 9090
