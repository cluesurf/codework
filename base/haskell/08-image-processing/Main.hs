{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Control.Concurrent (forkIO, newEmptyMVar, putMVar, takeMVar)
import Data.Array.IO (IOUArray, newArray_, readArray, writeArray)
import qualified Data.ByteString as B
import qualified Data.ByteString.Builder as BB
import qualified Data.ByteString.Char8 as BC
import qualified Data.ByteString.Lazy as BL
import Data.Int (Int64)
import Data.Word (Word8)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Printf (printf)
import Text.Read (readMaybe)

clampInt :: Int -> Int -> Int -> Int
clampInt v lo hi
  | v < lo = lo
  | v > hi = hi
  | otherwise = v
{-# INLINE clampInt #-}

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

forRange :: Int -> Int -> (Int -> IO ()) -> IO ()
forRange !start !end f = go start
  where
    go !i
      | i >= end = return ()
      | otherwise = f i >> go (i + 1)
{-# INLINE forRange #-}

runParallelRows :: Int -> Int -> (Int -> Int -> IO a) -> IO [a]
runParallelRows totalRows workers action =
  let !tc = max 1 (min workers totalRows)
  in if tc <= 1
       then do
         r <- action 0 totalRows
         return [r]
       else do
         let !rowsPerChunk = (totalRows + tc - 1) `div` tc
             spawnChunks !c !vars
               | c >= tc = return (reverse vars)
               | otherwise = do
                   let !y0 = c * rowsPerChunk
                       !y1 = min totalRows (y0 + rowsPerChunk)
                   if y0 >= totalRows
                     then spawnChunks (c + 1) vars
                     else do
                       mv <- newEmptyMVar
                       _ <- forkIO (action y0 y1 >>= putMVar mv)
                       spawnChunks (c + 1) (mv : vars)
         mvars <- spawnChunks 0 []
         mapM takeMVar mvars

gaussWeight :: Int -> Double
gaussWeight 0 = 1.0
gaussWeight 1 = 4.0
gaussWeight 2 = 6.0
gaussWeight 3 = 4.0
gaussWeight _ = 1.0
{-# INLINE gaussWeight #-}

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

  gray <- newArray_ (0, inCount - 1) :: IO (IOUArray Int Double)
  forRange 0 inCount $ \i -> do
    let !p = dataOffset + i * 3
        !r = fromIntegral (B.index raw p)
        !g = fromIntegral (B.index raw (p + 1))
        !b = fromIntegral (B.index raw (p + 2))
    writeArray gray i (0.299 * r + 0.587 * g + 0.114 * b)

  let !outCount = outW * outH
  resized <- newArray_ (0, outCount - 1) :: IO (IOUArray Int Double)
  _ <- runParallelRows outH workers $ \yStart yEnd ->
    forRange yStart yEnd $ \dy -> do
      let !sy =
            if outH > 1
              then fromIntegral dy * fromIntegral (inH - 1) / fromIntegral (outH - 1)
              else 0.0
          !y0 = floor sy
          !y1 = min (y0 + 1) (inH - 1)
          !fy = sy - fromIntegral y0
          !oneMinusFy = 1.0 - fy
          !row0 = y0 * inW
          !row1 = y1 * inW
          !outRow = dy * outW
      forRange 0 outW $ \dx -> do
        let !sx =
              if outW > 1
                then fromIntegral dx * fromIntegral (inW - 1) / fromIntegral (outW - 1)
                else 0.0
            !x0 = floor sx
            !x1 = min (x0 + 1) (inW - 1)
            !fx = sx - fromIntegral x0
            !oneMinusFx = 1.0 - fx
        !v00 <- readArray gray (row0 + x0)
        !v10 <- readArray gray (row0 + x1)
        !v01 <- readArray gray (row1 + x0)
        !v11 <- readArray gray (row1 + x1)
        let !val =
              oneMinusFx * oneMinusFy * v00
                + fx * oneMinusFy * v10
                + oneMinusFx * fy * v01
                + fx * fy * v11
        writeArray resized (outRow + dx) val

  blurred <- newArray_ (0, outCount - 1) :: IO (IOUArray Int Double)
  let !maxX = outW - 1
      !maxY = outH - 1
  _ <- runParallelRows outH workers $ \yStart yEnd ->
    forRange yStart yEnd $ \y -> do
      let !outRow = y * outW
      forRange 0 outW $ \x -> do
        let loopY !kyi !acc
              | kyi >= 5 = return acc
              | otherwise = do
                  let !sy = clampInt (y + kyi - 2) 0 maxY
                      !wy = gaussWeight kyi
                      !srcRow = sy * outW
                      loopX !kxi !accX
                        | kxi >= 5 = return accX
                        | otherwise = do
                            let !sx = clampInt (x + kxi - 2) 0 maxX
                            !v <- readArray resized (srcRow + sx)
                            loopX (kxi + 1) (accX + v * wy * gaussWeight kxi)
                  acc' <- loopX 0 acc
                  loopY (kyi + 1) acc'
        !total <- loopY 0 0.0
        writeArray blurred (outRow + x) (total / 256.0)

  edges <- newArray_ (0, outCount - 1) :: IO (IOUArray Int Double)
  extrema <- runParallelRows outH workers $ \yStart yEnd -> do
    let loopRows !y !lMin !lMax
          | y >= yEnd = return (lMin, lMax)
          | otherwise = do
              let !ym1 = clampInt (y - 1) 0 maxY * outW
                  !y0 = y * outW
                  !yp1 = clampInt (y + 1) 0 maxY * outW
                  loopCols !x !cMin !cMax
                    | x >= outW = return (cMin, cMax)
                    | otherwise = do
                        let !xm1 = clampInt (x - 1) 0 maxX
                            !xp1 = clampInt (x + 1) 0 maxX
                        !p00 <- readArray blurred (ym1 + xm1)
                        !p10 <- readArray blurred (ym1 + x)
                        !p20 <- readArray blurred (ym1 + xp1)
                        !p01 <- readArray blurred (y0 + xm1)
                        !p21 <- readArray blurred (y0 + xp1)
                        !p02 <- readArray blurred (yp1 + xm1)
                        !p12 <- readArray blurred (yp1 + x)
                        !p22 <- readArray blurred (yp1 + xp1)
                        let !gx = -p00 + p20 - 2.0 * p01 + 2.0 * p21 - p02 + p22
                            !gy = -p00 - 2.0 * p10 - p20 + p02 + 2.0 * p12 + p22
                            !mag = sqrt (gx * gx + gy * gy)
                        writeArray edges (y0 + x) mag
                        loopCols (x + 1) (min cMin mag) (max cMax mag)
              (lMin', lMax') <- loopCols 0 lMin lMax
              loopRows (y + 1) lMin' lMax'
    loopRows yStart (1e308 :: Double) (-1e308 :: Double)

  let !minV = foldl (\a (mn, _) -> min a mn) 1e308 extrema
      !maxV = foldl (\a (_, mx) -> max a mx) (-1e308) extrema
      !spanV = maxV - minV

      buildPixels !i !minB !maxB !total !bldr
        | i >= outCount = return (minB, maxB, total, bldr)
        | otherwise = do
            !mag <- readArray edges i
            let !val :: Word8
                !val =
                  if spanV < 1e-12
                    then 0
                    else
                      let !scaled = floor ((mag - minV) * 255.0 / spanV + 0.5) :: Int
                      in fromIntegral (clampInt scaled 0 255)
                !minB' = min minB val
                !maxB' = max maxB val
                !total' = total + fromIntegral val
            buildPixels (i + 1) minB' maxB' total' (bldr <> BB.word8 val)

  let header = "P5\n" ++ show outW ++ " " ++ show outH ++ "\n255\n"
  (minByte, maxByte, pixelSum, pixelBuilder) <- buildPixels 0 255 0 (0 :: Int64) (BB.string7 header)
  BL.writeFile outputPath (BB.toLazyByteString pixelBuilder)

  let !mean = fromIntegral pixelSum / fromIntegral outCount :: Double
  printf "dimensions %dx%d min %d max %d mean %.4f sum %d\n" outW outH (fromIntegral minByte :: Int) (fromIntegral maxByte :: Int) mean pixelSum
