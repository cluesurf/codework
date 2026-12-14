module Main where

import Prelude

import Code (runSieve)
import Data.Array (drop, head)
import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Data.Number.Format (fixed, toStringWith)
import Effect (Effect)
import Effect.Console (log)
import Node.Process (argv)

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  let
    limit = case head args >>= fromString of
      Just n | n >= 0 -> n
      _ -> 1000000
    summary = runSieve limit
  log (show summary.count <> " " <> show summary.lastPrime <> " " <> toStringWith (fixed 0) summary.sum)
