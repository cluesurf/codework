module Destructuring where

import Clash.Prelude

data Point = Point Int Int

summary :: (Int, Int, String, Int)
summary =
  let (Point x y, (name, score)) = (Point 3 4, ("Ada", 42))
  in (x, y, name, score)
