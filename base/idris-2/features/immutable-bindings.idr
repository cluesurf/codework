module ImmutableBindings

port : Int
port = 8080

nextPort : Int
nextPort = port + 1

-- Reassigning `port = 9090` is rejected at compile time because bindings are immutable.
