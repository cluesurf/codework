module AnonymousRecords (formatSummary, main) where

import Prelude

import Effect (Effect)
import Effect.Console (log)

formatSummary :: { name :: String, score :: Int } -> String
formatSummary entry = entry.name <> ": " <> show entry.score

main :: Effect Unit
main = log (formatSummary { name: "Ada", score: 95 })
