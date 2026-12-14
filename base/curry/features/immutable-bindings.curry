module ImmutableBindings (port, nextPort) where

port :: Int
port = 8080

nextPort :: Int
nextPort = port + 1

-- Reassigning an existing binding inside a local scope is rejected at compile time:
-- invalid = let p = 8080; p = 9090 in p

main :: IO ()
main = print (port, nextPort)
