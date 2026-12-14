-- Format PureScript source deterministically with purs-tidy:
--   purs-tidy format-in-place src/**/*.purs
-- Before:
--   greet::String->String
--   greet name="Hello, "<>name<>"!"
module Formatter (greet, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

greet :: String -> String
greet name = "Hello, " <> name <> "!"

main :: Effect Unit
main = log (greet "Ada")
