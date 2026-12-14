module Main where

import Prelude

import Code (pixelStats, runPipeline)
import Data.Array (drop, index, length, snoc)
import Data.Char (fromCharCode)
import Data.Int (fromString, toNumber)
import Data.Maybe (Maybe(..), fromMaybe)
import Data.Number.Format (fixed, toStringWith)
import Data.String.CodeUnits (fromCharArray)
import Effect (Effect)
import Effect.Console (log)
import Node.Buffer as Buffer
import Node.Encoding (Encoding(UTF8))
import Node.FS.Sync (readFile, writeFile)
import Node.Process (argv, exit)

type PpmHeader =
  { width :: Int
  , height :: Int
  , dataOffset :: Int
  }

isPnmWs :: Int -> Boolean
isPnmWs b = b == 32 || b == 9 || b == 10 || b == 13

parsePpmHeader :: Array Int -> Maybe PpmHeader
parsePpmHeader bytes = loop 0 []
  where
  len = length bytes

  skipWsAndComments :: Int -> Int
  skipWsAndComments i
    | i >= len = i
    | otherwise =
        let b = fromMaybe 0 (index bytes i)
        in
          if isPnmWs b then
            skipWsAndComments (i + 1)
          else if b == 35 then
            skipWsAndComments (skipComment (i + 1))
          else
            i

  skipComment :: Int -> Int
  skipComment i
    | i >= len = i
    | fromMaybe 0 (index bytes i) == 10 = i + 1
    | otherwise = skipComment (i + 1)

  readTokenEnd :: Int -> Int
  readTokenEnd i
    | i >= len = i
    | otherwise =
        let b = fromMaybe 0 (index bytes i)
        in
          if isPnmWs b || b == 35 then i else readTokenEnd (i + 1)

  tokenString :: Int -> Int -> String
  tokenString start stop = go start []
    where
    go i acc
      | i >= stop = fromCharArray acc
      | otherwise =
          let ch = fromMaybe ' ' (index bytes i >>= fromCharCode)
          in go (i + 1) (snoc acc ch)

  loop :: Int -> Array String -> Maybe PpmHeader
  loop pos tokens
    | length tokens >= 4 =
        case index tokens 0, index tokens 1 >>= fromString, index tokens 2 >>= fromString, index tokens 3 >>= fromString of
          Just "P6", Just w, Just h, Just 255 | w >= 1 && h >= 1 ->
            Just { width: w, height: h, dataOffset: pos + 1 }
          _, _, _, _ -> Nothing
    | pos >= len = Nothing
    | otherwise =
        let start = skipWsAndComments pos
        in
          if start >= len then
            Nothing
          else
            let stop = readTokenEnd start
            in loop stop (snoc tokens (tokenString start stop))

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0, index args 1, index args 2 >>= fromString, index args 3 >>= fromString of
    Just inputPpm, Just outputPgm, Just outW, Just outH | outW >= 1 && outH >= 1 -> do
      rawBuf <- readFile inputPpm
      rawBytes <- Buffer.toArray rawBuf
      case parsePpmHeader rawBytes of
        Nothing -> do
          log "Invalid P6 PPM header"
          exit 1
        Just header -> do
          let
            pixels = runPipeline rawBytes header.dataOffset header.width header.height outW outH
            headerText = "P5\n" <> show outW <> " " <> show outH <> "\n255\n"
          headerBuf <- Buffer.fromString headerText UTF8
          pixelBuf <- Buffer.fromArray pixels
          outBuf <- Buffer.concat [ headerBuf, pixelBuf ]
          writeFile outputPgm outBuf
          let
            stats = pixelStats pixels
            mean = toNumber stats.pixelSum / toNumber (outW * outH)
          log
            ( "dimensions "
                <> show outW
                <> "x"
                <> show outH
                <> " min "
                <> show stats.minU8
                <> " max "
                <> show stats.maxU8
                <> " mean "
                <> toStringWith (fixed 4) mean
                <> " sum "
                <> show stats.pixelSum
            )
    _, _, _, _ -> do
      log "Usage: Main.purs <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
      exit 1
