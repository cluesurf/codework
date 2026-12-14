module Main where

import Prelude

import Code (topWords)
import Data.Array (drop, index)
import Data.Foldable (for_)
import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)
import Node.Buffer as Buffer
import Node.FS.Sync (readFile)
import Node.Process (argv, exit)

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0 of
    Nothing -> do
      log "Usage: Main.purs <input_file> [top_n]"
      exit 1
    Just inputPath -> do
      let
        topN = case index args 1 >>= fromString of
          Just n | n >= 0 -> n
          _ -> 10
      buf <- readFile inputPath
      bytes <- Buffer.toArray buf
      let result = topWords bytes topN
      for_ result.top \(Tuple word count) ->
        log (word <> " " <> show count)
      log ("total " <> show result.total <> " unique " <> show result.unique)
