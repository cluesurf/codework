module Main where

import Prelude

import Code (multiplyAndSummarize)
import Data.Array (drop, index, length, slice)
import Data.Int (fromString)
import Data.List (List(..))
import Data.List as List
import Data.Maybe (Maybe(..), fromMaybe)
import Data.Number as Number
import Data.Number.Format (fixed, toStringWith)
import Data.String.CodeUnits (fromCharArray, toCharArray)
import Data.Traversable (traverse)
import Effect (Effect)
import Effect.Console (log)
import Node.Encoding (Encoding(UTF8))
import Node.FS.Sync (readTextFile)
import Node.Process (argv, exit)

isWhitespace :: Char -> Boolean
isWhitespace ch = ch == ' ' || ch == '\t' || ch == '\n' || ch == '\r'

splitWhitespace :: String -> Array String
splitWhitespace input = List.toUnfoldable (List.reverse (go 0 Nil Nil))
  where
  chars = toCharArray input
  len = length chars

  flush :: List Char -> List String -> List String
  flush Nil acc = acc
  flush revChars acc =
    let word = fromCharArray (List.toUnfoldable (List.reverse revChars))
    in Cons word acc

  go :: Int -> List Char -> List String -> List String
  go i revChars acc
    | i >= len = flush revChars acc
    | otherwise =
        let ch = fromMaybe ' ' (index chars i)
        in
          if isWhitespace ch then
            go (i + 1) Nil (flush revChars acc)
          else
            go (i + 1) (Cons ch revChars) acc

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0 of
    Nothing -> do
      log "Usage: Main.purs <input_file>"
      exit 1
    Just inputPath -> do
      content <- readTextFile UTF8 inputPath
      let tokens = splitWhitespace content
      case index tokens 0 >>= fromString of
        Just n | n >= 1 -> do
          let count = n * n
          case traverse Number.fromString (drop 1 tokens) of
            Just values | length values >= 2 * count -> do
              let
                matA = slice 0 count values
                matB = slice count (2 * count) values
                res = multiplyAndSummarize n matA matB
              log ("size " <> show res.size)
              log ("trace " <> toStringWith (fixed 6) res.trace)
              log ("sum " <> toStringWith (fixed 6) res.sum)
              log
                ( "corners "
                    <> toStringWith (fixed 6) res.c00
                    <> " "
                    <> toStringWith (fixed 6) res.cmid
                    <> " "
                    <> toStringWith (fixed 6) res.clast
                )
            _ -> do
              log "Invalid matrix values"
              exit 1
        _ -> do
          log "Invalid matrix size"
          exit 1
