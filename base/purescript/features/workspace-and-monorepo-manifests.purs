-- Root spago.yaml coordinates workspace packages sharing one spago.lock:
--   workspace:
--     packageSet:
--       registry: 54.0.0
--   packages:
--     - packages/math-lib/spago.yaml
--     - packages/app-bin/spago.yaml
-- Build all packages and run app-bin:
--   spago build && spago run -p app-bin
module WorkspaceAndMonorepoManifests (add, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

add :: Int -> Int -> Int
add a b = a + b

main :: Effect Unit
main = logShow (add 2 3)
