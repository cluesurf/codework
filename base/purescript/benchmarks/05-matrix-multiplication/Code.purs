module Code where

import Prelude

import Control.Monad.ST (ST, for)
import Control.Monad.ST as ST
import Control.Monad.ST.Ref as STRef
import Data.Array (index, replicate)
import Data.Array.ST as STArray
import Data.Maybe (fromMaybe)
import Data.Number (abs)

type MatrixSummary =
  { size :: Int
  , trace :: Number
  , sum :: Number
  , c00 :: Number
  , cmid :: Number
  , clast :: Number
  }

normalizeZero :: Number -> Number
normalizeZero x = if abs x < 1.0e-12 then 0.0 else x

multiplyAndSummarize :: Int -> Array Number -> Array Number -> MatrixSummary
multiplyAndSummarize n matA matB = ST.run compute
  where
  count = n * n

  compute :: forall h. ST h MatrixSummary
  compute = do
    matC <- STArray.thaw (replicate count 0.0)
    for 0 n \i -> do
      let iRow = i * n
      for 0 n \k -> do
        let
          aik = fromMaybe 0.0 (index matA (iRow + k))
          kRow = k * n
        for 0 n \j -> do
          let
            bkj = fromMaybe 0.0 (index matB (kRow + j))
            cIdx = iRow + j
          prev <- fromMaybe 0.0 <$> STArray.peek cIdx matC
          void $ STArray.poke cIdx (prev + aik * bkj) matC

    traceRef <- STRef.new 0.0
    for 0 n \i -> do
      val <- fromMaybe 0.0 <$> STArray.peek (i * n + i) matC
      void $ STRef.modify (_ + val) traceRef

    sumRef <- STRef.new 0.0
    for 0 count \idx -> do
      val <- fromMaybe 0.0 <$> STArray.peek idx matC
      void $ STRef.modify (_ + val) sumRef

    let mid = div n 2
    trace <- STRef.read traceRef
    totalSum <- STRef.read sumRef
    c00 <- fromMaybe 0.0 <$> STArray.peek 0 matC
    cmid <- fromMaybe 0.0 <$> STArray.peek (mid * n + mid) matC
    clast <- fromMaybe 0.0 <$> STArray.peek (count - 1) matC
    pure
      { size: n
      , trace: normalizeZero trace
      , sum: normalizeZero totalSum
      , c00: normalizeZero c00
      , cmid: normalizeZero cmid
      , clast: normalizeZero clast
      }
