module Code where

import Prelude

import Control.Monad.ST (ST, for)
import Control.Monad.ST as ST
import Control.Monad.ST.Ref as STRef
import Data.Array (index, length, replicate)
import Data.Array.ST as STArray
import Data.Int (floor, toNumber)
import Data.Maybe (fromMaybe)
import Data.Number (sqrt)

clampInt :: Int -> Int -> Int -> Int
clampInt v lo hi
  | v < lo = lo
  | v > hi = hi
  | otherwise = v

gaussWeight :: Int -> Number
gaussWeight (-2) = 1.0
gaussWeight (-1) = 4.0
gaussWeight 0 = 6.0
gaussWeight 1 = 4.0
gaussWeight 2 = 1.0
gaussWeight _ = 0.0

runPipeline :: Array Int -> Int -> Int -> Int -> Int -> Int -> Array Int
runPipeline rawBytes dataOffset inW inH outW outH = ST.run compute
  where
  inCount = inW * inH
  outCount = outW * outH

  compute :: forall h. ST h (Array Int)
  compute = do
    gray <- STArray.thaw (replicate inCount 0.0)
    for 0 inCount \i -> do
      let
        p = dataOffset + i * 3
        r = toNumber (fromMaybe 0 (index rawBytes p))
        g = toNumber (fromMaybe 0 (index rawBytes (p + 1)))
        b = toNumber (fromMaybe 0 (index rawBytes (p + 2)))
      void $ STArray.poke i (0.299 * r + 0.587 * g + 0.114 * b) gray

    resized <- STArray.thaw (replicate outCount 0.0)
    for 0 outH \dy -> do
      let
        sy = if outH > 1 then toNumber (dy * (inH - 1)) / toNumber (outH - 1) else 0.0
        y0 = floor sy
        y1 = min (y0 + 1) (inH - 1)
        fy = sy - toNumber y0
        omy = 1.0 - fy
      for 0 outW \dx -> do
        let
          sx = if outW > 1 then toNumber (dx * (inW - 1)) / toNumber (outW - 1) else 0.0
          x0 = floor sx
          x1 = min (x0 + 1) (inW - 1)
          fx = sx - toNumber x0
          omx = 1.0 - fx
        v00 <- fromMaybe 0.0 <$> STArray.peek (y0 * inW + x0) gray
        v10 <- fromMaybe 0.0 <$> STArray.peek (y0 * inW + x1) gray
        v01 <- fromMaybe 0.0 <$> STArray.peek (y1 * inW + x0) gray
        v11 <- fromMaybe 0.0 <$> STArray.peek (y1 * inW + x1) gray
        let
          val =
            omx * omy * v00
              + fx * omy * v10
              + omx * fy * v01
              + fx * fy * v11
        void $ STArray.poke (dy * outW + dx) val resized

    blurred <- STArray.thaw (replicate outCount 0.0)
    for 0 outH \y ->
      for 0 outW \x -> do
        accRef <- STRef.new 0.0
        for (-2) 3 \ky -> do
          let
            sy = clampInt (y + ky) 0 (outH - 1)
            wy = gaussWeight ky
            rowBase = sy * outW
          for (-2) 3 \kx -> do
            let
              sx = clampInt (x + kx) 0 (outW - 1)
              wx = gaussWeight kx
            px <- fromMaybe 0.0 <$> STArray.peek (rowBase + sx) resized
            void $ STRef.modify (_ + px * wy * wx) accRef
        acc <- STRef.read accRef
        void $ STArray.poke (y * outW + x) (acc / 256.0) blurred

    edges <- STArray.thaw (replicate outCount 0.0)
    minRef <- STRef.new 1.0e308
    maxRef <- STRef.new (-1.0e308)
    for 0 outH \y -> do
      let
        ym1 = clampInt (y - 1) 0 (outH - 1)
        yp1 = clampInt (y + 1) 0 (outH - 1)
      for 0 outW \x -> do
        let
          xm1 = clampInt (x - 1) 0 (outW - 1)
          xp1 = clampInt (x + 1) 0 (outW - 1)
        p00 <- fromMaybe 0.0 <$> STArray.peek (ym1 * outW + xm1) blurred
        p10 <- fromMaybe 0.0 <$> STArray.peek (ym1 * outW + x) blurred
        p20 <- fromMaybe 0.0 <$> STArray.peek (ym1 * outW + xp1) blurred
        p01 <- fromMaybe 0.0 <$> STArray.peek (y * outW + xm1) blurred
        p21 <- fromMaybe 0.0 <$> STArray.peek (y * outW + xp1) blurred
        p02 <- fromMaybe 0.0 <$> STArray.peek (yp1 * outW + xm1) blurred
        p12 <- fromMaybe 0.0 <$> STArray.peek (yp1 * outW + x) blurred
        p22 <- fromMaybe 0.0 <$> STArray.peek (yp1 * outW + xp1) blurred
        let
          gx = -p00 + p20 - 2.0 * p01 + 2.0 * p21 - p02 + p22
          gy = -p00 - 2.0 * p10 - p20 + p02 + 2.0 * p12 + p22
          mag = sqrt (gx * gx + gy * gy)
        void $ STArray.poke (y * outW + x) mag edges
        curMin <- STRef.read minRef
        when (mag < curMin) (void $ STRef.write mag minRef)
        curMax <- STRef.read maxRef
        when (mag > curMax) (void $ STRef.write mag maxRef)

    minV <- STRef.read minRef
    maxV <- STRef.read maxRef
    let span = maxV - minV

    outPixels <- STArray.thaw (replicate outCount 0)
    when (span >= 1.0e-12) do
      for 0 outCount \i -> do
        mag <- fromMaybe 0.0 <$> STArray.peek i edges
        let scaled = floor (((mag - minV) * 255.0) / span + 0.5)
        void $ STArray.poke i (clampInt scaled 0 255) outPixels

    STArray.freeze outPixels

pixelStats :: Array Int -> { minU8 :: Int, maxU8 :: Int, pixelSum :: Int }
pixelStats pixels = ST.run do
  minRef <- STRef.new 255
  maxRef <- STRef.new 0
  sumRef <- STRef.new 0
  for 0 (length pixels) \i -> do
    let px = fromMaybe 0 (index pixels i)
    curMin <- STRef.read minRef
    when (px < curMin) (void $ STRef.write px minRef)
    curMax <- STRef.read maxRef
    when (px > curMax) (void $ STRef.write px maxRef)
    void $ STRef.modify (_ + px) sumRef
  minU8 <- STRef.read minRef
  maxU8 <- STRef.read maxRef
  pixelSum <- STRef.read sumRef
  pure { minU8, maxU8, pixelSum }
