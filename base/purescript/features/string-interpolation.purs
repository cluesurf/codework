-- Uses purescript-interpolate (`Data.Interpolate`) from the Spago package set.
module StringInterpolation (formatStatus, main) where

import Prelude

import Data.Interpolate (i)
import Effect (Effect)
import Effect.Console (log)

formatStatus :: String -> Int -> String
formatStatus name unreadCount =
  i "Hello, " name " (" unreadCount " unread)"

main :: Effect Unit
main = log (formatStatus "Ada" 3)
