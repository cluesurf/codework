module SelectiveImports (main) where

import Prelude hiding (max, min)

import Effect (Effect)
import Effect.Console (logShow)
import Stats (max, min)

-- abs (-3) is a compile-time UnknownName error because abs was not imported.
main :: Effect Unit
main = do
  logShow (min 3 7)
  logShow (max 3 7)
