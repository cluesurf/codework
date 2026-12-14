{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Code (multiplyAndSummarize)
import qualified Data.ByteString.Char8 as BC
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Printf (printf)
import Text.Read (readMaybe)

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

  (trace, total, c00, cmid, clast) <- multiplyAndSummarize n (parseDoubles aToks) (parseDoubles bToks)

  putStrLn ("size " ++ show n)
  printf "trace %.6f\n" (cleanZero trace)
  printf "sum %.6f\n" (cleanZero total)
  printf "corners %.6f %.6f %.6f\n" (cleanZero c00) (cleanZero cmid) (cleanZero clast)
