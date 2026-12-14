{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Code (Job (..), JobResult (..), Outcome (..), runJobs)
import Data.Char (isSpace)
import Data.Int (Int64)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Read (readMaybe)

trim :: String -> String
trim = dropWhile isSpace . reverse . dropWhile isSpace . reverse

parseJobs :: String -> [Job]
parseJobs content = foldr step [] (lines content)
  where
    step raw acc =
      let line = trim raw
      in if null line || head line == '#'
           then acc
           else case words line of
             (jid : tStr : _) -> case readMaybe tStr of
               Just tMs -> Job jid tMs : acc
               Nothing -> acc
             _ -> acc

main :: IO ()
main = do
  args <- getArgs
  (baseUrl, jobsPath, concurrency) <- case args of
    (u : p : cStr : _) ->
      return (u, p, max 1 (maybe 4 id (readMaybe cStr)))
    [u, p] -> return (u, p, 4)
    _ -> do
      hPutStrLn stderr "Usage: program <base_url> <jobs_file> <concurrency>"
      exitFailure

  content <- readFile jobsPath
  let jobs = parseJobs content
  sorted <- runJobs baseUrl jobs concurrency

  let emit (!okCnt, !failCnt, !checksum) res = case resOutcome res of
        Ok val -> do
          putStrLn (resId res ++ " ok " ++ show val)
          return (okCnt + 1, failCnt, checksum + val)
        HttpError code -> do
          putStrLn (resId res ++ " http_error " ++ show code)
          return (okCnt, failCnt + 1, checksum)
        Timeout -> do
          putStrLn (resId res ++ " timeout")
          return (okCnt, failCnt + 1, checksum)

      go [] st = return st
      go (r : rs) st = emit st r >>= go rs

  (okCnt, failCnt, checksum) <- go sorted (0 :: Int, 0 :: Int, 0 :: Int64)
  putStrLn ("completed " ++ show okCnt ++ " failed " ++ show failCnt ++ " checksum " ++ show checksum)
