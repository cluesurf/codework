module Code where

import Prelude

import Data.Array (concat, length, range, reverse, snoc, sortBy, uncons)
import Data.Char (fromCharCode, toCharCode)
import Data.Either (Either(..))
import Data.Foldable (foldl)
import Data.Int (fromString)
import Data.Int.Bits (zshr, (.&.))
import Data.Maybe (Maybe(..), fromMaybe)
import Data.String (Pattern(..), split, trim)
import Data.String.CodeUnits (fromCharArray, toCharArray)
import Data.Traversable (traverse)
import Effect.Aff (Aff, forkAff, joinFiber, makeAff, nonCanceler)
import Effect.Aff.AVar as AVar
import Effect.Class (liftEffect)
import Node.Buffer as Buffer
import Node.ChildProcess (defaultExecOptions, execFile)
import Node.Encoding (Encoding(UTF8))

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

joinNewlines :: Array String -> String
joinNewlines arr = case uncons arr of
  Nothing -> ""
  Just { head, tail } -> foldl (\acc s -> acc <> "\n" <> s) head tail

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

runPool :: String -> Array Job -> Int -> Aff (Array JobResult)
runPool _ [] _ = pure []
runPool rawBaseUrl jobs concurrency = do
  let
    cleanBase = dropTrailingSlashes rawBaseUrl
    workerCount = max 1 (min concurrency (length jobs))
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
  pure (sortBy (\a b -> compare a.id b.id) (concat nested))
