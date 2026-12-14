module ImmutableBindings (port, nextPort) where

{-@ port :: { v:Int | v == 8080 } @-}
port :: Int
port = 8080

{-@ nextPort :: { v:Int | v == 8081 } @-}
nextPort :: Int
nextPort = port + 1

-- Reassigning an immutable binding is a compile-time error:
-- port = 9090

main :: IO ()
main = print (port, nextPort)
