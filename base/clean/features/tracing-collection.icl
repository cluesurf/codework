module Main

import StdEnv

:: Node = Node String [Node]

Start :: String
Start =
    let
        tailNode = Node "tail" []
        middle   = Node "middle" [tailNode]
        headNode = Node "head" [middle]
        // Unreachable cyclic graph reclaimed by Clean's tracing garbage collector
        orphanA  = Node "a" [orphanB]
        orphanB  = Node "b" [orphanA]
    in
        case headNode of Node label _ -> label
