module BlockScope exposing (blockScopeDemo)


-- Elm confines let bindings strictly to their enclosing `in` expression
-- and rejects shadowing an outer variable name in nested scopes.
blockScopeDemo : ( Int, Int )
blockScopeDemo =
    let
        total =
            10

        innerTotal =
            let
                scopedTotal =
                    25
            in
            scopedTotal
    in
    ( innerTotal, total )
