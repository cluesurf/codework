module Main

import StdEnv

:: Point2D :== (Real, Real)

manhattan :: Point2D -> Real
manhattan (x, y) = abs x + abs y

Start :: Real
Start = manhattan (3.0, 4.0)
