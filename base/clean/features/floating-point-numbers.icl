module Main

import StdEnv

circleArea :: Real -> Real
circleArea radius = 3.141592653589793 * radius * radius

Start :: (Real, Real, Bool)
Start =
    let
        area = circleArea 2.5
        inf  = 1.0 / 0.0
        nan  = 0.0 / 0.0
    in
        (area, inf, nan <> nan)
