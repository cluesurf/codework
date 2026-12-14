module LexicalScope exposing (addBase, callerResult)


addBase : Int -> Int
addBase =
    let
        base =
            10
    in
    \x -> x + base


callerResult : Int
callerResult =
    let
        base =
            100
    in
    addBase 5
