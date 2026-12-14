module StructuralEquality exposing (Node(..), samples)


type Node
    = Node String (List Int)


samples : ( Bool, Bool )
samples =
    let
        first =
            Node "a" [ 1, 2 ]

        second =
            Node "a" [ 1, 2 ]

        different =
            Node "a" [ 1, 3 ]
    in
    ( first == second
    , first == different
    )
