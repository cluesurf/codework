module FloatingPointNumbers exposing (areaSample, circleArea, infinityCheck, nanCheck)


circleArea : Float -> Float
circleArea radius =
    3.141592653589793 * radius * radius


areaSample : Float
areaSample =
    circleArea 2.5


infinityCheck : Bool
infinityCheck =
    isInfinite (1.0 / 0.0)


nanCheck : ( Bool, Bool )
nanCheck =
    let
        indeterminate =
            0.0 / 0.0
    in
    ( isNaN indeterminate
    , indeterminate /= indeterminate
    )
