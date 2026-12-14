-- spago.yaml:
--   package:
--     name: greet-cli
--     dependencies: [ console, effect, prelude ]
--     bundle:
--       module: Main
--       outfile: dist/greet-cli.js
-- Build and bundle directly with:
--   spago build && spago bundle
module Main (main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

main :: Effect Unit
main = log "greet-cli built"
