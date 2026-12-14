module Main

import StdEnv

port :: Int
port = 8080

nextPort :: Int
nextPort = port + 1

// Reassigning 'port = 9090' is rejected at compile time (duplicate definition)
Start :: (Int, Int)
Start = (port, nextPort)
