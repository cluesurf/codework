port :: Int
port = 8080

nextPort :: Int
nextPort = port + 1

-- Reassigning `port = 9090` is rejected at compile time as a duplicate definition.
main :: IO ()
main = print (port, nextPort)
