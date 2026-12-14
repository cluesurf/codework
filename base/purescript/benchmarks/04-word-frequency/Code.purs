module Code where

import Prelude

import Data.Array (index, length, sortBy, take)
import Data.Char (fromCharCode)
import Data.List (List(..))
import Data.List as List
import Data.Map as Map
import Data.Maybe (Maybe(..), fromMaybe, maybe)
import Data.String.CodeUnits (fromCharArray)
import Data.Tuple (Tuple(..))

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

topWords :: Array Int -> Int -> { top :: Array (Tuple String Int), total :: Int, unique :: Int }
topWords bytes topN =
  let
    result = countWords bytes
    entries = Map.toUnfoldable result.counts :: Array (Tuple String Int)
    sorted = sortBy compareEntries entries
  in
    { top: take topN sorted, total: result.total, unique: Map.size result.counts }
