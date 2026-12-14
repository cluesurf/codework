module PersistentCollections exposing (deriveVersion, sample)

import Array


deriveVersion : List Int -> Int -> ( List Int, List Int )
deriveVersion initial extra =
    let
        base =
            Array.fromList initial

        next =
            Array.push extra base
    in
    ( Array.toList base, Array.toList next )


sample : ( List Int, List Int )
sample =
    deriveVersion [ 1, 2, 3 ] 4
