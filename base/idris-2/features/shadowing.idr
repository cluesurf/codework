module Shadowing

import Data.Maybe
import Data.String

shadowedResult : Int
shadowedResult =
  let value : String = "42"
      value : Int = fromMaybe 0 (parseInteger value)
      value : Int = value * 2
  in value
