module LetPolymorphism exposing (pairIdentity)


pairIdentity : ( Int, String )
pairIdentity =
    let
        id x =
            x
    in
    ( id 42, id "ok" )
