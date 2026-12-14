module Main where

import Prelude

import Code (checkTree, makeTree, runIterations)
import Data.Array (drop, head)
import Data.Int (fromString)
import Data.Int.Bits (shl)
import Data.Maybe (Maybe(..))
import Effect (Effect)
import Effect.Console (log)
import Node.Process (argv)

sweepDepths :: Int -> Int -> Int -> Effect Unit
sweepDepths depth effectiveMax minDepth
  | depth > effectiveMax = pure unit
  | otherwise = do
      let
        iterations = shl 1 (effectiveMax - depth + minDepth)
        total = runIterations iterations depth 0
      log (show iterations <> "\t trees of depth " <> show depth <> "\t check: " <> show total)
      sweepDepths (depth + 2) effectiveMax minDepth

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  let
    minDepth = 4
    requestedMax = case head args >>= fromString of
      Just d -> d
      Nothing -> 14
    effectiveMax = max (minDepth + 2) requestedMax
    stretchDepth = effectiveMax + 1
    stretchTree = makeTree stretchDepth
  log ("stretch tree of depth " <> show stretchDepth <> "\t check: " <> show (checkTree stretchTree))
  let longLivedTree = makeTree effectiveMax
  sweepDepths minDepth effectiveMax minDepth
  log ("long lived tree of depth " <> show effectiveMax <> "\t check: " <> show (checkTree longLivedTree))
