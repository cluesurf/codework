module SelectiveImports exposing (samples)

import Basics exposing (Int)
import Stats exposing (max, min)


-- Only `min` and `max` are exposed from `Stats`; referencing `abs (-3)`
-- is a compile-time NAMING ERROR because `abs` is not imported.
samples : ( Int, Int )
samples =
    ( min 3 7
    , max 3 7
    )
