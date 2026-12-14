module TypeAliases where

import Clash.Prelude

type Point2D = (Float, Float)

manhattan :: Point2D -> Float
manhattan (x, y) = abs x + abs y

distance :: Float
distance = manhattan (3.0, 4.0)
