module ArrayBoundsChecking exposing (readAt, samples)

import Array exposing (Array)


readAt : Array Int -> Int -> Maybe Int
readAt nums index =
    Array.get index nums


-- `Array.get` checks bounds safely and returns `Nothing` instead of reading
-- unowned memory or throwing an exception.
samples : ( Maybe Int, Maybe Int )
samples =
    let
        nums =
            Array.fromList [ 10, 20, 30 ]
    in
    ( readAt nums 2
    , readAt nums 5
    )
