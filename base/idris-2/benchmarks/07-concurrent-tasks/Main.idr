module Main

import Data.IORef
import Data.List
import Data.Maybe
import Data.String
import System
import System.Concurrency
import System.File

record Job where
  constructor MkJob
  jobId : String
  jobTimeoutMs : Int

data Outcome
  = JOk Integer
  | JHttpError Int
  | JTimeout

record JobResult where
  constructor MkJobResult
  resId : String
  resOutcome : Outcome

dropTrailingSlashes : String -> String
dropTrailingSlashes s = fastPack (reverse (dropWhile (== '/') (reverse (fastUnpack s))))

hexDigit : Int -> Char
hexDigit n =
  if n < 10
    then chr (48 + n)
    else chr (55 + n)

percentEncode : String -> String
percentEncode s = fastConcat (map encodeChar (fastUnpack s))
  where
    isSafe : Char -> Bool
    isSafe ch =
      (ch >= 'A' && ch <= 'Z') ||
      (ch >= 'a' && ch <= 'z') ||
      (ch >= '0' && ch <= '9') ||
      ch == '-' || ch == '_' || ch == '.' || ch == '~'

    encodeChar : Char -> String
    encodeChar ch =
      if isSafe ch
        then fastPack [ch]
        else
          let b = ord ch `mod` 256
              hi = b `div` 16
              lo = b `mod` 16
          in fastPack ['%', hexDigit hi, hexDigit lo]

padLeftZero : Int -> String -> String
padLeftZero width s =
  let len = cast {to=Int} (length s)
  in if len >= width
       then s
       else fastPack (replicate (cast {to=Nat} (width - len)) '0') ++ s

formatTimeoutSec : Int -> String
formatTimeoutSec ms =
  let clamped = max 1 ms
      secs = clamped `div` 1000
      remMs = clamped `mod` 1000
  in show secs ++ "." ++ padLeftZero 3 (show remMs)

readAllHandle : File -> List String -> IO String
readAllHandle f acc = do
  eof <- fEOF f
  if eof
    then pure (fastConcat (reverse acc))
    else do
      Right line <- fGetLine f
        | Left _ => pure (fastConcat (reverse acc))
      readAllHandle f (line :: acc)

splitNewlines : String -> List String
splitNewlines s = go (fastUnpack s) [] []
  where
    go : List Char -> List Char -> List String -> List String
    go [] cur acc = reverse (fastPack (reverse cur) :: acc)
    go ('\n' :: cs) cur acc = go cs [] (fastPack (reverse cur) :: acc)
    go (c :: cs) cur acc = go cs (c :: cur) acc

executeJob : String -> Job -> IO JobResult
executeJob cleanBase job = do
  let url = cleanBase ++ "/job/" ++ percentEncode (jobId job)
  let timeoutStr = formatTimeoutSec (jobTimeoutMs job)
  let cmd = "curl -sS --max-time " ++ timeoutStr ++ " -w \"\\n%{http_code}\" '" ++ url ++ "'"
  Right procHandle <- popen cmd Read
    | Left _ => pure (MkJobResult (jobId job) JTimeout)
  rawOut <- readAllHandle procHandle []
  rc <- pclose procHandle
  if rc /= 0
    then pure (MkJobResult (jobId job) JTimeout)
    else case reverse (splitNewlines rawOut) of
      (codeLine :: bodyRev) => case the (Maybe Int) (parseInteger (trim codeLine)) of
        Just 200 =>
          let body = trim (fastConcat (intersperse "\n" (reverse bodyRev)))
          in case the (Maybe Integer) (parseInteger body) of
               Just val => pure (MkJobResult (jobId job) (JOk val))
               Nothing => pure (MkJobResult (jobId job) JTimeout)
        Just code =>
          if code > 0
            then pure (MkJobResult (jobId job) (JHttpError code))
            else pure (MkJobResult (jobId job) JTimeout)
        Nothing => pure (MkJobResult (jobId job) JTimeout)
      [] => pure (MkJobResult (jobId job) JTimeout)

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

workerLoop : String -> IORef (List Job) -> Mutex -> IORef (List JobResult) -> Mutex -> Channel () -> IO ()
workerLoop cleanBase queueRef queueMu resultsRef resultsMu doneChan = do
  mutexAcquire queueMu
  q <- readIORef queueRef
  mJob <- case q of
    [] => pure Nothing
    (j :: js) => do
      writeIORef queueRef js
      pure (Just j)
  mutexRelease queueMu
  case mJob of
    Nothing => channelPut doneChan ()
    Just job => do
      res <- executeJob cleanBase job
      mutexAcquire resultsMu
      modifyIORef resultsRef (\rs => res :: rs)
      mutexRelease resultsMu
      workerLoop cleanBase queueRef queueMu resultsRef resultsMu doneChan

spawnWorkers : Int -> IO () -> IO ()
spawnWorkers n act =
  if n <= 0
    then pure ()
    else do
      _ <- fork act
      spawnWorkers (n - 1) act

waitWorkers : Int -> Channel () -> IO ()
waitWorkers n chan =
  if n <= 0
    then pure ()
    else do
      _ <- channelGet chan
      waitWorkers (n - 1) chan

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
  let cleanBase = dropTrailingSlashes baseUrl
  let workerCount = min concurrency (cast {to=Int} (length jobs))
  results <-
    if workerCount <= 0
      then pure (the (List JobResult) [])
      else do
        queueRef <- newIORef jobs
        queueMu <- makeMutex
        resultsRef <- newIORef (the (List JobResult) [])
        resultsMu <- makeMutex
        doneChan <- makeChannel {a=()}
        spawnWorkers workerCount (workerLoop cleanBase queueRef queueMu resultsRef resultsMu doneChan)
        waitWorkers workerCount doneChan
        readIORef resultsRef
  let sorted = sortBy (\a, b => compare (resId a) (resId b)) results
  (okCnt, failCnt, checksum) <- emitResults sorted 0 0 0
  putStrLn ("completed " ++ show okCnt ++ " failed " ++ show failCnt ++ " checksum " ++ show checksum)
