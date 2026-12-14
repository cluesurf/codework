module Destructuring

record Point where
  constructor MkPoint
  x : Int
  y : Int

summary : String
summary =
  let MkPoint x y = MkPoint 3 4
      (name, score) = ("Ada", 42)
  in name ++ ": " ++ show (x + y + score)
