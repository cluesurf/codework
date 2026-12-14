{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Code (processImage)
import qualified Data.ByteString as B
import qualified Data.ByteString.Char8 as BC
import qualified Data.ByteString.Lazy as BL
import Data.Word (Word8)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Printf (printf)
import Text.Read (readMaybe)

isHeaderSpace :: Word8 -> Bool
isHeaderSpace b = b == 32 || b == 9 || b == 10 || b == 13
{-# INLINE isHeaderSpace #-}

parseP6Header :: B.ByteString -> IO (Int, Int, Int)
parseP6Header buf = loop 0 []
  where
    !len = B.length buf

    skipSpace !i
      | i < len && isHeaderSpace (B.index buf i) = skipSpace (i + 1)
      | otherwise = i

    skipComment !i
      | i < len && B.index buf i /= 10 = skipComment (i + 1)
      | otherwise = i

    readToken !i
      | i < len && not (isHeaderSpace (B.index buf i)) && B.index buf i /= 35 = readToken (i + 1)
      | otherwise = i

    loop !i !acc
      | length acc >= 4 || i >= len = finish i (reverse acc)
      | otherwise =
          let !i1 = skipSpace i
          in if i1 < len && B.index buf i1 == 35
               then loop (skipComment i1) acc
               else
                 let !i2 = readToken i1
                 in if i2 > i1
                      then
                        let !tok = BC.unpack (B.take (i2 - i1) (B.drop i1 buf))
                        in loop i2 (tok : acc)
                      else finish i2 (reverse acc)

    finish !offset toks = case toks of
      ("P6" : wStr : hStr : mStr : _) ->
        case (readMaybe wStr, readMaybe hStr, readMaybe mStr) of
          (Just w, Just h, Just (255 :: Int)) | w > 0 && h > 0 -> return (w, h, offset + 1)
          _ -> do
            hPutStrLn stderr "Invalid P6 header dimensions or maxval"
            exitFailure
      _ -> do
        hPutStrLn stderr "Invalid P6 PPM header"
        exitFailure

main :: IO ()
main = do
  args <- getArgs
  (inputPath, outputPath, outW, outH, workers) <- case args of
    (ip : op : wStr : hStr : rest) ->
      case (readMaybe wStr, readMaybe hStr) of
        (Just w, Just h) | w > 0 && h > 0 ->
          let wrk = case rest of
                (wk : _) -> max 1 (maybe 1 id (readMaybe wk))
                [] -> 1
          in return (ip, op, w, h, wrk)
        _ -> do
          hPutStrLn stderr "Invalid output dimensions"
          exitFailure
    _ -> do
      hPutStrLn stderr "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
      exitFailure

  raw <- B.readFile inputPath
  (inW, inH, dataOffset) <- parseP6Header raw
  let !inCount = inW * inH
  if B.length raw < dataOffset + inCount * 3
    then do
      hPutStrLn stderr "Truncated P6 pixel payload"
      exitFailure
    else return ()

  (pgmBytes, minByte, maxByte, pixelSum) <- processImage raw inW inH dataOffset outW outH workers
  BL.writeFile outputPath pgmBytes

  let !mean = fromIntegral pixelSum / fromIntegral (outW * outH) :: Double
  printf "dimensions %dx%d min %d max %d mean %.4f sum %d\n" outW outH (fromIntegral minByte :: Int) (fromIntegral maxByte :: Int) mean pixelSum
