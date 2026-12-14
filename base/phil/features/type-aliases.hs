module TypeAliases (Point2D, manhattan, distance) where

type Point2D = (Double, Double)

manhattan :: Point2D -> Double
manhattan (x, y) = abs x + abs y

distance :: Double
distance = manhattan (3.0, 4.0)
