module ImmutableBindings (port, nextPort) where

port :: Int
port = 8080

nextPort :: Int
nextPort = port + 1

-- Reassigning port in the same scope is rejected at compile time:
-- port = 9090 -- Multiple declarations of 'port'

main :: IO ()
main = print (port, nextPort)
