module Main where

import Prelude

import Data.Array (concat, drop, index, length, range, reverse, snoc, sortBy, uncons)
import Data.Char (fromCharCode, toCharCode)
import Data.Either (Either(..))
import Data.Foldable (foldl, for_)
import Data.Int (fromString)
import Data.Int.Bits (zshr, (.&.))
import Data.Maybe (Maybe(..), fromMaybe)
import Data.String (Pattern(..), split, trim)
import Data.String.CodeUnits (fromCharArray, take, toCharArray)
import Data.Traversable (traverse)
import Effect (Effect)
import Effect.Aff (Aff, forkAff, joinFiber, launchAff_, makeAff, nonCanceler)
import Effect.Aff.AVar as AVar
import Effect.Class (liftEffect)
import Effect.Console (log)
import Node.Buffer as Buffer
import Node.ChildProcess (defaultExecOptions, execFile)
import Node.Encoding (Encoding(UTF8))
import Node.FS.Sync (readTextFile)
import Node.Process (argv, exit)

type Job =
  { id :: String
  , timeoutMs :: Int
  }

data Outcome
  = JobOk Int
  | JobHttpError Int
  | JobTimeout

type JobResult =
  { id :: String
  , outcome :: Outcome
  }

dropTrailingSlashes :: String -> String
dropTrailingSlashes s =
  let
    chars = toCharArray s
    trimmed = go (reverse chars)
  in
    fromCharArray (reverse trimmed)
  where
  go cs = case uncons cs of
    Just { head: '/', tail } -> go tail
    _ -> cs

percentEncode :: String -> String
percentEncode s = foldl (\acc ch -> acc <> encodeChar ch) "" (toCharArray s)
  where
  hexDigit :: Int -> Char
  hexDigit n = fromMaybe '0' (fromCharCode (if n < 10 then 48 + n else 55 + n))

  isSafe :: Int -> Boolean
  isSafe c =
    (c >= 65 && c <= 90)
      || (c >= 97 && c <= 122)
      || (c >= 48 && c <= 57)
      || c == 45
      || c == 95
      || c == 46
      || c == 126

  encodeChar :: Char -> String
  encodeChar ch =
    let c = toCharCode ch .&. 0xFF
    in
      if isSafe c then
        fromCharArray [ ch ]
      else
        fromCharArray [ '%', hexDigit (zshr c 4), hexDigit (c .&. 0x0F) ]

formatTimeoutSec :: Int -> String
formatTimeoutSec ms =
  let
    clamped = max 1 ms
    secs = div clamped 1000
    remMs = mod clamped 1000
    remStr = show remMs
    padded =
      if remMs < 10 then "00" <> remStr
      else if remMs < 100 then "0" <> remStr
      else remStr
  in
    show secs <> "." <> padded

parseJobs :: String -> Array Job
parseJobs content = foldl step [] (split (Pattern "\n") content)
  where
  step :: Array Job -> String -> Array Job
  step acc raw =
    let line = trim raw
    in
      if line == "" || take 1 line == "#" then
        acc
      else
        let parts = splitWhitespace line
        in case index parts 0, index parts 1 >>= fromString of
          Just jid, Just timeoutMs -> snoc acc { id: jid, timeoutMs }
          _, _ -> acc

splitWhitespace :: String -> Array String
splitWhitespace s = go (toCharArray s) [] []
  where
  isWs ch = ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n'

  go chars cur acc = case uncons chars of
    Nothing ->
      if length cur == 0 then acc else snoc acc (fromCharArray cur)
    Just { head: ch, tail } ->
      if isWs ch then
        let nextAcc = if length cur == 0 then acc else snoc acc (fromCharArray cur)
        in go tail [] nextAcc
      else
        go tail (snoc cur ch) acc

executeJob :: String -> Job -> Aff JobResult
executeJob cleanBase job = do
  let
    url = cleanBase <> "/job/" <> percentEncode job.id
    timeoutStr = formatTimeoutSec job.timeoutMs
    args = [ "-sS", "--max-time", timeoutStr, "-w", "\n%{http_code}", url ]
  res <- makeAff \done -> do
    void $ execFile "curl" args defaultExecOptions \execRes ->
      done (Right execRes)
    pure nonCanceler
  case res.error of
    Just _ -> pure { id: job.id, outcome: JobTimeout }
    Nothing -> do
      stdoutStr <- liftEffect (Buffer.toString UTF8 res.stdout)
      let parts = split (Pattern "\n") stdoutStr
      case uncons (reverse parts) of
        Nothing -> pure { id: job.id, outcome: JobTimeout }
        Just { head: codeLine, tail: revBody } ->
          case fromString (trim codeLine) of
            Just 200 ->
              let body = trim (joinNewlines (reverse revBody))
              in case fromString body of
                Just val -> pure { id: job.id, outcome: JobOk val }
                Nothing -> pure { id: job.id, outcome: JobTimeout }
            Just code | code > 0 ->
              pure { id: job.id, outcome: JobHttpError code }
            _ ->
              pure { id: job.id, outcome: JobTimeout }

joinNewlines :: Array String -> String
joinNewlines arr = case uncons arr of
  Nothing -> ""
  Just { head, tail } -> foldl (\acc s -> acc <> "\n" <> s) head tail

runPool :: String -> Array Job -> Int -> Aff (Array JobResult)
runPool _ [] _ = pure []
runPool cleanBase jobs concurrency = do
  let workerCount = max 1 (min concurrency (length jobs))
  queueVar <- AVar.new jobs
  let
    worker :: Array JobResult -> Aff (Array JobResult)
    worker acc = do
      remaining <- AVar.take queueVar
      case uncons remaining of
        Nothing -> do
          AVar.put [] queueVar
          pure acc
        Just { head: job, tail } -> do
          AVar.put tail queueVar
          result <- executeJob cleanBase job
          worker (snoc acc result)
  fibers <- traverse (\_ -> forkAff (worker [])) (range 1 workerCount)
  nested <- traverse joinFiber fibers
  pure (concat nested)

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0, index args 1 of
    Just rawBaseUrl, Just jobsPath -> do
      let
        concurrency = case index args 2 >>= fromString of
          Just c | c >= 1 -> c
          _ -> 4
        cleanBase = dropTrailingSlashes rawBaseUrl
      content <- readTextFile UTF8 jobsPath
      let jobs = parseJobs content
      launchAff_ do
        results <- runPool cleanBase jobs concurrency
        let sorted = sortBy (\a b -> compare a.id b.id) results
        liftEffect do
          let
            summary = foldl
              (\acc r -> case r.outcome of
                JobOk val ->
                  { ok: acc.ok + 1, fail: acc.fail, checksum: acc.checksum + val }
                JobHttpError _ ->
                  { ok: acc.ok, fail: acc.fail + 1, checksum: acc.checksum }
                JobTimeout ->
                  { ok: acc.ok, fail: acc.fail + 1, checksum: acc.checksum }
              )
              { ok: 0, fail: 0, checksum: 0 }
              sorted
          for_ sorted \r -> case r.outcome of
            JobOk val -> log (r.id <> " ok " <> show val)
            JobHttpError code -> log (r.id <> " http_error " <> show code)
            JobTimeout -> log (r.id <> " timeout")
          log
            ( "completed "
                <> show summary.ok
                <> " failed "
                <> show summary.fail
                <> " checksum "
                <> show summary.checksum
            )
    _, _ -> do
      log "Usage: Main.purs <base_url> <jobs_file> <concurrency>"
      exit 1
