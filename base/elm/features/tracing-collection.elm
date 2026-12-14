module TracingCollection exposing (Node(..), liveTail)


type Node
    = Node String (Maybe Node)


type ThunkNode
    = ThunkNode String (() -> ThunkNode)


tailValue : Node -> String
tailValue (Node label nextNode) =
    case nextNode of
        Nothing -> label
        Just child -> tailValue child


-- The runtime tracing GC keeps `head` alive while reclaiming unreachable cycles.
liveTail : String
liveTail =
    let
        head = Node "head" (Just (Node "middle" (Just (Node "tail" Nothing))))
        orphanA () = ThunkNode "orphanA" orphanB
        orphanB () = ThunkNode "orphanB" orphanA
        _ = orphanA ()
    in
    tailValue head
