-- spago.yaml:
--   package:
--     name: hello-demo
--     dependencies:
--       - console
--       - effect
--       - prelude
-- Build and execute with Spago:
--   spago build && spago run
module Main (main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

main :: Effect Unit
main = log "hello-demo ready"
