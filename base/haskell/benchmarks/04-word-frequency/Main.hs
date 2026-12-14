{-# LANGUAGE BangPatterns #-}

module Main (main) where

import qualified Data.ByteString as B
import qualified Data.ByteString.Char8 as BC
import Data.Int (Int64)
import Data.List (sortBy)
import qualified Data.Map.Strict as Map
import Data.Maybe (fromMaybe)
import Data.Word (Word8)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Read (readMaybe)

isAsciiAlpha :: Word8 -> Bool
isAsciiAlpha b = (b >= 65 && b <= 90) || (b >= 97 && b <= 122)
{-# INLINE isAsciiAlpha #-}

toLowerAscii :: Word8 -> Word8
toLowerAscii b
  | b >= 65 && b <= 90 = b + 32
  | otherwise = b
{-# INLINE toLowerAscii #-}

countWords :: B.ByteString -> (Map.Map B.ByteString Int64, Int64)
countWords bs = skipNonAlpha 0 Map.empty 0
  where
    !len = B.length bs

    skipNonAlpha :: Int -> Map.Map B.ByteString Int64 -> Int64 -> (Map.Map B.ByteString Int64, Int64)
    skipNonAlpha !i !acc !total
      | i >= len = (acc, total)
      | isAsciiAlpha (B.index bs i) = scanWord i (i + 1) acc total
      | otherwise = skipNonAlpha (i + 1) acc total

    scanWord :: Int -> Int -> Map.Map B.ByteString Int64 -> Int64 -> (Map.Map B.ByteString Int64, Int64)
    scanWord !start !j !acc !total
      | j < len && isAsciiAlpha (B.index bs j) = scanWord start (j + 1) acc total
      | otherwise =
          let !word = B.map toLowerAscii (B.take (j - start) (B.drop start bs))
              !acc' = Map.insertWith (+) word 1 acc
          in skipNonAlpha j acc' (total + 1)

compareEntry :: (B.ByteString, Int64) -> (B.ByteString, Int64) -> Ordering
compareEntry (w1, c1) (w2, c2) =
  case compare c2 c1 of
    EQ -> compare w1 w2
    ord -> ord

main :: IO ()
main = do
  args <- getArgs
  (filePath, topN) <- case args of
    (p : t : _) -> return (p, max 0 (fromMaybe 10 (readMaybe t)))
    [p] -> return (p, 10)
    [] -> do
      hPutStrLn stderr "Usage: program <input_file> [top_n]"
      exitFailure
  content <- B.readFile filePath
  let (counts, total) = countWords content
      unique = Map.size counts
      sorted = sortBy compareEntry (Map.toList counts)
  mapM_ (\(w, c) -> putStrLn (BC.unpack w ++ " " ++ show c)) (take topN sorted)
  putStrLn ("total " ++ show total ++ " unique " ++ show unique)
