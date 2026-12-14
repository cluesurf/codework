module Main where

import Prelude

import Control.Monad.ST (ST, while)
import Control.Monad.ST as ST
import Control.Monad.ST.Ref as STRef
import Data.Array (drop, head, replicate)
import Data.Array.ST as STArray
import Data.Int (fromString, toNumber)
import Data.Maybe (Maybe(..), fromMaybe)
import Data.Number.Format (fixed, toStringWith)
import Effect (Effect)
import Effect.Console (log)
import Node.Process (argv)

type SieveSummary =
  { count :: Int
  , lastPrime :: Int
  , sum :: Number
  }

runSieve :: Int -> SieveSummary
runSieve limit
  | limit < 2 = { count: 0, lastPrime: 0, sum: 0.0 }
  | otherwise = ST.run compute
  where
  compute :: forall h. ST h SieveSummary
  compute = do
    flags <- STArray.thaw (replicate (limit + 1) true)
    void $ STArray.poke 0 false flags
    void $ STArray.poke 1 false flags

    pRef <- STRef.new 2
    while (do
      p <- STRef.read pRef
      pure (p <= div limit p)
    ) do
      p <- STRef.read pRef
      isPrime <- fromMaybe false <$> STArray.peek p flags
      when isPrime do
        mRef <- STRef.new (p * p)
        while (do
          m <- STRef.read mRef
          pure (m <= limit)
        ) do
          m <- STRef.read mRef
          void $ STArray.poke m false flags
          void $ STRef.modify (_ + p) mRef
      void $ STRef.modify (_ + 1) pRef

    countRef <- STRef.new 0
    lastRef <- STRef.new 0
    sumRef <- STRef.new 0.0
    iRef <- STRef.new 2
    while (do
      i <- STRef.read iRef
      pure (i <= limit)
    ) do
      i <- STRef.read iRef
      isPrime <- fromMaybe false <$> STArray.peek i flags
      when isPrime do
        void $ STRef.modify (_ + 1) countRef
        void $ STRef.write i lastRef
        void $ STRef.modify (_ + toNumber i) sumRef
      void $ STRef.modify (_ + 1) iRef

    count <- STRef.read countRef
    lastPrime <- STRef.read lastRef
    totalSum <- STRef.read sumRef
    pure { count, lastPrime, sum: totalSum }

main :: Effect Unit
main = do
  args <- drop 2 <$> argv
  let
    limit = case head args >>= fromString of
      Just n | n >= 0 -> n
      _ -> 1000000
    summary = runSieve limit
  log (show summary.count <> " " <> show summary.lastPrime <> " " <> toStringWith (fixed 0) summary.sum)
