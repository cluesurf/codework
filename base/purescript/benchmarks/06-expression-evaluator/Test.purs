module Main where

import Prelude

import Code (EvalError, errorTag, evaluate)
import Data.Array (drop, index)
import Data.Either (Either(..))
import Data.Foldable (for_)
import Data.Maybe (Maybe(..))
import Data.Number (abs)
import Data.Number.Format (fixed, toStringWith)
import Data.String (Pattern(..), split, trim)
import Data.String.CodeUnits (take)
import Effect (Effect)
import Effect.Console (log)
import Node.Encoding (Encoding(UTF8))
import Node.FS.Sync (readTextFile)
import Node.Process (argv, exit)

formatResult :: Either EvalError Number -> String
formatResult (Left err) = "error " <> errorTag err
formatResult (Right val) =
  let normalized = if abs val < 1.0e-12 then 0.0 else val
  in "ok " <> toStringWith (fixed 6) normalized

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0 of
    Nothing -> do
      log "Usage: Main.purs <input_file>"
      exit 1
    Just inputPath -> do
      content <- readTextFile UTF8 inputPath
      let lines = split (Pattern "\n") content
      for_ lines \raw -> do
        let line = trim raw
        when (line /= "" && take 1 line /= "#") do
          log (formatResult (evaluate line))
