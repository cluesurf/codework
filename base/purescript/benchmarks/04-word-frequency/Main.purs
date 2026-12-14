module Main where

import Prelude

import Data.Array (drop, index, length, sortBy, take)
import Data.Char (fromCharCode)
import Data.Foldable (for_)
import Data.Int (fromString)
import Data.List (List(..))
import Data.List as List
import Data.Map as Map
import Data.Maybe (Maybe(..), fromMaybe, maybe)
import Data.String.CodeUnits (fromCharArray)
import Data.Tuple (Tuple(..))
import Effect (Effect)
import Effect.Console (log)
import Node.Buffer as Buffer
import Node.FS.Sync (readFile)
import Node.Process (argv, exit)

countWords :: Array Int -> { counts :: Map.Map String Int, total :: Int }
countWords bytes = go 0 Nil Map.empty 0
  where
  len = length bytes

  flush :: List Int -> Map.Map String Int -> Int -> { counts :: Map.Map String Int, total :: Int }
  flush Nil counts total = { counts, total }
  flush revCodes counts total =
    let
      chars = List.toUnfoldable (map (\c -> fromMaybe '?' (fromCharCode c)) (List.reverse revCodes)) :: Array Char
      word = fromCharArray chars
      nextCounts = Map.alter (Just <<< maybe 1 (_ + 1)) word counts
    in
      { counts: nextCounts, total: total + 1 }

  go :: Int -> List Int -> Map.Map String Int -> Int -> { counts :: Map.Map String Int, total :: Int }
  go i revCodes counts total
    | i >= len = flush revCodes counts total
    | otherwise =
        let
          b = fromMaybe 0 (index bytes i)
        in
          if b >= 65 && b <= 90 then
            go (i + 1) (Cons (b + 32) revCodes) counts total
          else if b >= 97 && b <= 122 then
            go (i + 1) (Cons b revCodes) counts total
          else
            let flushed = flush revCodes counts total
            in go (i + 1) Nil flushed.counts flushed.total

compareEntries :: Tuple String Int -> Tuple String Int -> Ordering
compareEntries (Tuple w1 c1) (Tuple w2 c2) =
  case compare c2 c1 of
    EQ -> compare w1 w2
    other -> other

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
      let
        result = countWords bytes
        entries = Map.toUnfoldable result.counts :: Array (Tuple String Int)
        sorted = sortBy compareEntries entries
        topEntries = take topN sorted
      for_ topEntries \(Tuple word count) ->
        log (word <> " " <> show count)
      log ("total " <> show result.total <> " unique " <> show (Map.size result.counts))
