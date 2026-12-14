module RecordPunning (Endpoint, buildEndpoint, describeEndpoint, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

type Endpoint = { host :: String, port :: Int }

buildEndpoint :: Endpoint
buildEndpoint =
  let
    host = "api.local"
    port = 443
  in
    { host, port }

describeEndpoint :: Endpoint -> String
describeEndpoint { host, port } = host <> ":" <> show port

main :: Effect Unit
main = log (describeEndpoint buildEndpoint)
