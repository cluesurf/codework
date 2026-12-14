{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Control.Concurrent (MVar, forkIO, modifyMVar, newEmptyMVar, newMVar, putMVar, takeMVar)
import Control.Monad (replicateM)
import Data.Bits ((.&.), shiftR)
import Data.Char (chr, isSpace, ord)
import Data.Int (Int64)
import Data.List (intercalate, sortBy)
import System.Environment (getArgs)
import System.Exit (ExitCode (..), exitFailure)
import System.IO (hPutStrLn, stderr)
import System.Process (readProcessWithExitCode)
import Text.Printf (printf)
import Text.Read (readMaybe)

data Job = Job
  { jobId :: !String
  , jobTimeoutMs :: !Int
  }

data Outcome
  = Ok !Int64
  | HttpError !Int
  | Timeout

data JobResult = JobResult
  { resId :: !String
  , resOutcome :: !Outcome
  }

trim :: String -> String
trim = dropWhile isSpace . reverse . dropWhile isSpace . reverse

dropTrailingSlashes :: String -> String
dropTrailingSlashes = reverse . dropWhile (== '/') . reverse

hexDigit :: Int -> Char
hexDigit n
  | n < 10 = chr (48 + n)
  | otherwise = chr (55 + n)

percentEncode :: String -> String
percentEncode = concatMap encodeChar
  where
    encodeChar ch
      | isSafe ch = [ch]
      | otherwise =
          let b = ord ch .&. 0xFF
          in ['%', hexDigit (b `shiftR` 4), hexDigit (b .&. 0x0F)]
    isSafe ch =
      (ch >= 'A' && ch <= 'Z')
        || (ch >= 'a' && ch <= 'z')
        || (ch >= '0' && ch <= '9')
        || ch == '-'
        || ch == '_'
        || ch == '.'
        || ch == '~'

formatTimeoutSec :: Int -> String
formatTimeoutSec ms =
  let clamped = max 1 ms
      secs = clamped `div` 1000
      remMs = clamped `mod` 1000
  in printf "%d.%03d" secs remMs

splitOnNewline :: String -> [String]
splitOnNewline [] = [""]
splitOnNewline s =
  case break (== '\n') s of
    (line, []) -> [line]
    (line, _ : rest) -> line : splitOnNewline rest

executeJob :: String -> Job -> IO JobResult
executeJob cleanBase job = do
  let url = cleanBase ++ "/job/" ++ percentEncode (jobId job)
      timeoutStr = formatTimeoutSec (jobTimeoutMs job)
  (exitCode, stdoutStr, _) <-
    readProcessWithExitCode
      "curl"
      ["-sS", "--max-time", timeoutStr, "-w", "\n%{http_code}", url]
      ""
  case exitCode of
    ExitFailure _ -> return (JobResult (jobId job) Timeout)
    ExitSuccess ->
      let parts = splitOnNewline stdoutStr
      in case reverse parts of
           (codeLine : bodyRev) ->
             case readMaybe (trim codeLine) :: Maybe Int of
               Just 200 ->
                 let body = trim (intercalate "\n" (reverse bodyRev))
                 in case readMaybe body :: Maybe Int64 of
                      Just val -> return (JobResult (jobId job) (Ok val))
                      Nothing -> return (JobResult (jobId job) Timeout)
               Just code
                 | code > 0 -> return (JobResult (jobId job) (HttpError code))
                 | otherwise -> return (JobResult (jobId job) Timeout)
               Nothing -> return (JobResult (jobId job) Timeout)
           [] -> return (JobResult (jobId job) Timeout)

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

workerLoop :: String -> MVar [Job] -> MVar [JobResult] -> [JobResult] -> IO ()
workerLoop cleanBase queueVar doneVar !acc = do
  mJob <- modifyMVar queueVar $ \q -> case q of
    [] -> return ([], Nothing)
    (j : js) -> return (js, Just j)
  case mJob of
    Nothing -> putMVar doneVar acc
    Just job -> do
      res <- executeJob cleanBase job
      workerLoop cleanBase queueVar doneVar (res : acc)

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
      cleanBase = dropTrailingSlashes baseUrl
      workerCount = min concurrency (length jobs)

  results <-
    if workerCount <= 0
      then return []
      else do
        queueVar <- newMVar jobs
        doneVars <- replicateM workerCount newEmptyMVar
        mapM_ (\dv -> forkIO (workerLoop cleanBase queueVar dv [])) doneVars
        chunks <- mapM takeMVar doneVars
        return (concat chunks)

  let sorted = sortBy (\a b -> compare (resId a) (resId b)) results
      emit (!okCnt, !failCnt, !checksum) res = case resOutcome res of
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
