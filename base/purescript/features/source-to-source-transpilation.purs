-- `spago build` transpiles this module to readable ES module JavaScript at
-- output/SourceToSourceTranspilation/index.js:
--   export var greet = function (name) { return "Hello, " + name + "!"; };
module SourceToSourceTranspilation (greet, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

greet :: String -> String
greet name = "Hello, " <> name <> "!"

main :: Effect Unit
main = log (greet "Ada")
