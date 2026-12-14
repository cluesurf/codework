-- spago.yaml pins helper-lib >=1.0.0 <2.0.0 and generates spago.lock with exact
-- package versions and SHA-256 integrity hashes:
--   spago build
--   spago build --offline
module LockfileReproducibleResolution (addVersioned, main) where

import Prelude

import Effect (Effect)
import Effect.Console (logShow)

addVersioned :: Int -> Int -> Int
addVersioned a b = a + b

main :: Effect Unit
main = logShow (addVersioned 20 22)
