module Shadowing (shadowedValue, main) where

import Prelude

import Data.Identity (Identity(..))
import Data.Int (fromString)
import Data.Maybe (fromMaybe)
import Effect (Effect)
import Effect.Console (logShow)

shadowedValue :: Int
shadowedValue =
  let
    Identity result = do
      value <- pure "42"
      value <- pure (fromMaybe 0 (fromString value))
      value <- pure (value * 2)
      pure value
  in
    result

main :: Effect Unit
main = logShow shadowedValue
