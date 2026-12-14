-- Compile one PureScript module to JavaScript and Erlang or C++ via CoreFn backends:
--   spago build                              -- JavaScript ES modules
--   purs compile --codegen corefn && purerl  -- Erlang BEAM target
module MultiTargetSingleCodebase (greet, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

greet :: String -> String
greet name = "Hello, " <> name <> "!"

main :: Effect Unit
main = log (greet "Ada")
