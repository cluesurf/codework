module UnusedBindingDiagnostics (computeArea, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

-- An unreferenced local binding like `extra = width + height` triggers
-- PureScript's UnusedName compiler warning; prefixing with `_` silences it.
computeArea :: Int -> Int -> Int
computeArea width height =
  let
    _extra = width + height
  in
    width * height

main :: Effect Unit
main = logShow (computeArea 6 7)
