module LiteralPatterns (httpLabel, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

httpLabel :: Int -> String
httpLabel code = case code of
  200 -> "ok"
  404 -> "not_found"
  500 -> "server_error"
  _ -> "other"

main :: Effect Unit
main = do
  log (httpLabel 200)
  log (httpLabel 404)
  log (httpLabel 418)
