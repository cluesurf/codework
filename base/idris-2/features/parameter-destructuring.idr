module ParameterDestructuring

record Point where
  constructor MkPoint
  x : Int
  y : Int

manhattan : Point -> Int
manhattan (MkPoint x y) = abs x + abs y

distanceOne : Int
distanceOne = manhattan (MkPoint (-3) 4)

distanceTwo : Int
distanceTwo = manhattan (MkPoint 0 5)
