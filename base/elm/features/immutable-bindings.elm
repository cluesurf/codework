module ImmutableBindings exposing (nextPort, serverPort)


serverPort : Int
serverPort =
    8080


nextPort : Int
nextPort =
    serverPort + 1


-- Reassigning `serverPort = 9090` is a compile-time duplicate definition error in Elm.
