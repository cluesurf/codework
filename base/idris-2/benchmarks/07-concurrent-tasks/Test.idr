module Main

import Code
import Data.List
import Data.Maybe
import Data.String
import System
import System.File

parseJobs : String -> List Job
parseJobs content = foldr step [] (lines content)
  where
    step : String -> List Job -> List Job
    step raw acc =
      let line = trim raw
      in if line == "" || isPrefixOf "#" line
           then acc
           else case words line of
             (jid :: tStr :: _) => case the (Maybe Int) (parseInteger tStr) of
               Just tMs => MkJob jid tMs :: acc
               Nothing => acc
             _ => acc

parseCli : List String -> Maybe (String, String, Int)
parseCli (_ :: u :: p :: cStr :: _) =
  let c = max 1 (fromMaybe 4 (the (Maybe Int) (parseInteger (trim cStr))))
  in Just (u, p, c)
parseCli (_ :: u :: p :: Nil) = Just (u, p, 4)
parseCli _ = Nothing

emitResults : List JobResult -> Int -> Int -> Integer -> IO (Int, Int, Integer)
emitResults [] okCnt failCnt checksum = pure (okCnt, failCnt, checksum)
emitResults (r :: rs) okCnt failCnt checksum = case resOutcome r of
  JOk val => do
    putStrLn (resId r ++ " ok " ++ show val)
    emitResults rs (okCnt + 1) failCnt (checksum + val)
  JHttpError code => do
    putStrLn (resId r ++ " http_error " ++ show code)
    emitResults rs okCnt (failCnt + 1) checksum
  JTimeout => do
    putStrLn (resId r ++ " timeout")
    emitResults rs okCnt (failCnt + 1) checksum

main : IO ()
main = do
  args <- getArgs
  Just (baseUrl, jobsPath, concurrency) <- pure (parseCli args)
    | Nothing => do
        putStrLn "Usage: program <base_url> <jobs_file> <concurrency>"
        exitFailure
  Right content <- readFile jobsPath
    | Left err => do
        putStrLn ("Failed to read jobs file: " ++ show err)
        exitFailure
  let jobs = parseJobs content
  sorted <- runJobs baseUrl jobs concurrency
  (okCnt, failCnt, checksum) <- emitResults sorted 0 0 0
  putStrLn ("completed " ++ show okCnt ++ " failed " ++ show failCnt ++ " checksum " ++ show checksum)
