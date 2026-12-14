module Main where

import Prelude

import Control.Monad.ST (ST, for)
import Control.Monad.ST as ST
import Control.Monad.ST.Ref as STRef
import Data.Array (drop, index, length, replicate, slice)
import Data.Array.ST as STArray
import Data.Int (fromString)
import Data.List (List(..))
import Data.List as List
import Data.Maybe (Maybe(..), fromMaybe)
import Data.Number (abs)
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

type MatrixSummary =
  { size :: Int
  , trace :: Number
  , sum :: Number
  , c00 :: Number
  , cmid :: Number
  , clast :: Number
  }

normalizeZero :: Number -> Number
normalizeZero x = if abs x < 1.0e-12 then 0.0 else x

multiplyAndSummarize :: Int -> Array Number -> Array Number -> MatrixSummary
multiplyAndSummarize n matA matB = ST.run compute
  where
  count = n * n

  compute :: forall h. ST h MatrixSummary
  compute = do
    matC <- STArray.thaw (replicate count 0.0)
    for 0 n \i -> do
      let iRow = i * n
      for 0 n \k -> do
        let
          aik = fromMaybe 0.0 (index matA (iRow + k))
          kRow = k * n
        for 0 n \j -> do
          let
            bkj = fromMaybe 0.0 (index matB (kRow + j))
            cIdx = iRow + j
          prev <- fromMaybe 0.0 <$> STArray.peek cIdx matC
          void $ STArray.poke cIdx (prev + aik * bkj) matC

    traceRef <- STRef.new 0.0
    for 0 n \i -> do
      val <- fromMaybe 0.0 <$> STArray.peek (i * n + i) matC
      void $ STRef.modify (_ + val) traceRef

    sumRef <- STRef.new 0.0
    for 0 count \idx -> do
      val <- fromMaybe 0.0 <$> STArray.peek idx matC
      void $ STRef.modify (_ + val) sumRef

    let mid = div n 2
    trace <- STRef.read traceRef
    totalSum <- STRef.read sumRef
    c00 <- fromMaybe 0.0 <$> STArray.peek 0 matC
    cmid <- fromMaybe 0.0 <$> STArray.peek (mid * n + mid) matC
    clast <- fromMaybe 0.0 <$> STArray.peek (count - 1) matC
    pure
      { size: n
      , trace: normalizeZero trace
      , sum: normalizeZero totalSum
      , c00: normalizeZero c00
      , cmid: normalizeZero cmid
      , clast: normalizeZero clast
      }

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
