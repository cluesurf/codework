module Main

import StdEnv

:: Shape = Circle Real | Rect Real Real

area :: Shape -> Real
area (Circle r) = 3.141592653589793 * r * r
area (Rect w h) = w * h

Start :: (Real, Real)
Start = (area (Circle 2.0), area (Rect 3.0 4.0))
