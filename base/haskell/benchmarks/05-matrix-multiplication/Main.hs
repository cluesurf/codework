{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Data.Array.IO (IOUArray, newArray, newListArray, readArray, writeArray)
import qualified Data.ByteString.Char8 as BC
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Printf (printf)
import Text.Read (readMaybe)

forLoop :: Int -> Int -> (Int -> IO ()) -> IO ()
forLoop !start !end f = go start
  where
    go !i
      | i >= end = return ()
      | otherwise = f i >> go (i + 1)
{-# INLINE forLoop #-}

parseDoubles :: [BC.ByteString] -> [Double]
parseDoubles = map (\tok -> maybe 0.0 id (readMaybe (BC.unpack tok)))

cleanZero :: Double -> Double
cleanZero x
  | abs x < 0.5e-6 && x < 0.0 = 0.0
  | x == 0.0 = 0.0
  | otherwise = x

main :: IO ()
main = do
  args <- getArgs
  filePath <- case args of
    (p : _) -> return p
    [] -> do
      hPutStrLn stderr "Usage: program <input_file>"
      exitFailure
  content <- BC.readFile filePath
  let tokens = BC.words content
  (n, rest) <- case tokens of
    (nTok : rs) -> case readMaybe (BC.unpack nTok) of
      Just val | val >= 1 -> return (val, rs)
      _ -> do
        hPutStrLn stderr "Invalid matrix size"
        exitFailure
    [] -> do
      hPutStrLn stderr "Empty matrix file"
      exitFailure

  let !count = n * n
      (aToks, rest2) = splitAt count rest
      (bToks, _) = splitAt count rest2
  if length aToks < count || length bToks < count
    then do
      hPutStrLn stderr "Truncated matrix data"
      exitFailure
    else return ()

  a <- newListArray (0, count - 1) (parseDoubles aToks) :: IO (IOUArray Int Double)
  b <- newListArray (0, count - 1) (parseDoubles bToks) :: IO (IOUArray Int Double)
  c <- newArray (0, count - 1) 0.0 :: IO (IOUArray Int Double)

  forLoop 0 n $ \i -> do
    let !iRow = i * n
    forLoop 0 n $ \k -> do
      !aik <- readArray a (iRow + k)
      let !kRow = k * n
      forLoop 0 n $ \j -> do
        !bkj <- readArray b (kRow + j)
        !cij <- readArray c (iRow + j)
        writeArray c (iRow + j) (cij + aik * bkj)

  let sumTrace !i !acc
        | i >= n = return acc
        | otherwise = do
            v <- readArray c (i * n + i)
            sumTrace (i + 1) (acc + v)

      sumAll !i !acc
        | i >= count = return acc
        | otherwise = do
            v <- readArray c i
            sumAll (i + 1) (acc + v)

  !trace <- sumTrace 0 0.0
  !total <- sumAll 0 0.0
  let !mid = n `div` 2
  !c00 <- readArray c 0
  !cmid <- readArray c (mid * n + mid)
  !clast <- readArray c (count - 1)

  putStrLn ("size " ++ show n)
  printf "trace %.6f\n" (cleanZero trace)
  printf "sum %.6f\n" (cleanZero total)
  printf "corners %.6f %.6f %.6f\n" (cleanZero c00) (cleanZero cmid) (cleanZero clast)
