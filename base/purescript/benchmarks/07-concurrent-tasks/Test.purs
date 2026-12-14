module Main where

import Prelude

import Code (Job, Outcome(..), runPool)
import Data.Array (drop, index, length, snoc, uncons)
import Data.Foldable (foldl, for_)
import Data.Int (fromString)
import Data.Maybe (Maybe(..))
import Data.String (Pattern(..), split, trim)
import Data.String.CodeUnits (fromCharArray, take, toCharArray)
import Effect (Effect)
import Effect.Aff (launchAff_)
import Effect.Class (liftEffect)
import Effect.Console (log)
import Node.Encoding (Encoding(UTF8))
import Node.FS.Sync (readTextFile)
import Node.Process (argv, exit)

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

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  case index args 0, index args 1 of
    Just rawBaseUrl, Just jobsPath -> do
      let
        concurrency = case index args 2 >>= fromString of
          Just c | c >= 1 -> c
          _ -> 4
      content <- readTextFile UTF8 jobsPath
      let jobs = parseJobs content
      launchAff_ do
        sorted <- runPool rawBaseUrl jobs concurrency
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
