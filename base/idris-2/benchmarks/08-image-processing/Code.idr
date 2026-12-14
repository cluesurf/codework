module Code

import Data.Buffer
import Data.String

clampInt : Int -> Int -> Int -> Int
clampInt v lo hi = if v < lo then lo else if v > hi then hi else v

buildGray : Buffer -> Int -> Int -> Buffer -> Int -> IO ()
buildGray raw dataOffset inCount gray i =
  if i >= inCount
    then pure ()
    else do
      let p = dataOffset + i * 3
      rB <- getBits8 raw p
      gB <- getBits8 raw (p + 1)
      bB <- getBits8 raw (p + 2)
      let r = cast {to=Double} (cast {to=Int} rB)
      let g = cast {to=Double} (cast {to=Int} gB)
      let b = cast {to=Double} (cast {to=Int} bB)
      setDouble gray (i * 8) (0.299 * r + 0.587 * g + 0.114 * b)
      buildGray raw dataOffset inCount gray (i + 1)

resizeRow : Buffer -> Int -> Int -> Buffer -> Int -> Int -> Int -> Double -> Double -> Int -> Int -> Double -> Int -> IO ()
resizeRow gray inW inH resized outW dx dy sy fy y0 y1 oneMinusFy row0 =
  if dx >= outW
    then pure ()
    else do
      let sx = if outW > 1 then cast {to=Double} dx * cast {to=Double} (inW - 1) / cast {to=Double} (outW - 1) else 0.0
      let x0 = cast {to=Int} (floor sx)
      let x1 = min (x0 + 1) (inW - 1)
      let fx = sx - cast {to=Double} x0
      let oneMinusFx = 1.0 - fx
      let row1 = y1 * inW
      v00 <- getDouble gray ((row0 + x0) * 8)
      v10 <- getDouble gray ((row0 + x1) * 8)
      v01 <- getDouble gray ((row1 + x0) * 8)
      v11 <- getDouble gray ((row1 + x1) * 8)
      let val = oneMinusFx * oneMinusFy * v00 +
                fx * oneMinusFy * v10 +
                oneMinusFx * fy * v01 +
                fx * fy * v11
      setDouble resized ((dy * outW + dx) * 8) val
      resizeRow gray inW inH resized outW (dx + 1) dy sy fy y0 y1 oneMinusFy row0

resizeAll : Buffer -> Int -> Int -> Buffer -> Int -> Int -> Int -> IO ()
resizeAll gray inW inH resized outW outH dy =
  if dy >= outH
    then pure ()
    else do
      let sy = if outH > 1 then cast {to=Double} dy * cast {to=Double} (inH - 1) / cast {to=Double} (outH - 1) else 0.0
      let y0 = cast {to=Int} (floor sy)
      let y1 = min (y0 + 1) (inH - 1)
      let fy = sy - cast {to=Double} y0
      let oneMinusFy = 1.0 - fy
      let row0 = y0 * inW
      resizeRow gray inW inH resized outW 0 dy sy fy y0 y1 oneMinusFy row0
      resizeAll gray inW inH resized outW outH (dy + 1)

gaussWeight : Int -> Double
gaussWeight 0 = 1.0
gaussWeight 1 = 4.0
gaussWeight 2 = 6.0
gaussWeight 3 = 4.0
gaussWeight 4 = 1.0
gaussWeight _ = 0.0

blurKernelX : Buffer -> Int -> Int -> Int -> Int -> Int -> Double -> Double -> IO Double
blurKernelX resized outW maxX x syOff kxi wy acc =
  if kxi >= 5
    then pure acc
    else do
      let sx = clampInt (x + kxi - 2) 0 maxX
      v <- getDouble resized ((syOff + sx) * 8)
      blurKernelX resized outW maxX x syOff (kxi + 1) wy (acc + v * wy * gaussWeight kxi)

blurKernelY : Buffer -> Int -> Int -> Int -> Int -> Int -> Int -> Double -> IO Double
blurKernelY resized outW maxX maxY x y kyi acc =
  if kyi >= 5
    then pure acc
    else do
      let sy = clampInt (y + kyi - 2) 0 maxY
      let wy = gaussWeight kyi
      nextAcc <- blurKernelX resized outW maxX x (sy * outW) 0 wy acc
      blurKernelY resized outW maxX maxY x y (kyi + 1) nextAcc

blurRow : Buffer -> Buffer -> Int -> Int -> Int -> Int -> Int -> IO ()
blurRow resized blurred outW maxX maxY y x =
  if x >= outW
    then pure ()
    else do
      acc <- blurKernelY resized outW maxX maxY x y 0 0.0
      setDouble blurred ((y * outW + x) * 8) (acc / 256.0)
      blurRow resized blurred outW maxX maxY y (x + 1)

blurAll : Buffer -> Buffer -> Int -> Int -> Int -> IO ()
blurAll resized blurred outW outH y =
  if y >= outH
    then pure ()
    else do
      blurRow resized blurred outW (outW - 1) (outH - 1) y 0
      blurAll resized blurred outW outH (y + 1)

sobelRow : Buffer -> Buffer -> Int -> Int -> Int -> Int -> Int -> Int -> Int -> Double -> Double -> IO (Double, Double)
sobelRow blurred edges outW maxX y ym1 y0 yp1 x minV maxV =
  if x >= outW
    then pure (minV, maxV)
    else do
      let xm1 = clampInt (x - 1) 0 maxX
      let xp1 = clampInt (x + 1) 0 maxX
      p00 <- getDouble blurred ((ym1 + xm1) * 8)
      p10 <- getDouble blurred ((ym1 + x) * 8)
      p20 <- getDouble blurred ((ym1 + xp1) * 8)
      p01 <- getDouble blurred ((y0 + xm1) * 8)
      p21 <- getDouble blurred ((y0 + xp1) * 8)
      p02 <- getDouble blurred ((yp1 + xm1) * 8)
      p12 <- getDouble blurred ((yp1 + x) * 8)
      p22 <- getDouble blurred ((yp1 + xp1) * 8)
      let gx = negate p00 + p20 - 2.0 * p01 + 2.0 * p21 - p02 + p22
      let gy = negate p00 - 2.0 * p10 - p20 + p02 + 2.0 * p12 + p22
      let mag = sqrt (gx * gx + gy * gy)
      setDouble edges ((y * outW + x) * 8) mag
      let nextMin = min minV mag
      let nextMax = max maxV mag
      sobelRow blurred edges outW maxX y ym1 y0 yp1 (x + 1) nextMin nextMax

sobelAll : Buffer -> Buffer -> Int -> Int -> Int -> Double -> Double -> IO (Double, Double)
sobelAll blurred edges outW outH y minV maxV =
  if y >= outH
    then pure (minV, maxV)
    else do
      let maxY = outH - 1
      let maxX = outW - 1
      let ym1 = clampInt (y - 1) 0 maxY * outW
      let y0 = y * outW
      let yp1 = clampInt (y + 1) 0 maxY * outW
      (nMin, nMax) <- sobelRow blurred edges outW maxX y ym1 y0 yp1 0 minV maxV
      sobelAll blurred edges outW outH (y + 1) nMin nMax

writeBytesFromString : Buffer -> Int -> List Char -> IO ()
writeBytesFromString _ _ [] = pure ()
writeBytesFromString buf idx (c :: cs) = do
  setBits8 buf idx (cast {to=Bits8} (ord c))
  writeBytesFromString buf (idx + 1) cs

normalizeAll : Buffer -> Buffer -> Int -> Int -> Double -> Double -> Int -> Int -> Int -> Integer -> IO (Int, Int, Integer)
normalizeAll edges outBuf headerLen outCount minV span i minByte maxByte sumAcc =
  if i >= outCount
    then pure (minByte, maxByte, sumAcc)
    else do
      mag <- getDouble edges (i * 8)
      let val = if span < 1.0e-12
                  then 0
                  else clampInt (cast {to=Int} (floor ((mag - minV) * 255.0 / span + 0.5))) 0 255
      setBits8 outBuf (headerLen + i) (cast {to=Bits8} val)
      normalizeAll edges outBuf headerLen outCount minV span (i + 1) (min minByte val) (max maxByte val) (sumAcc + cast {to=Integer} val)

export
processImage : Buffer -> Int -> Int -> Int -> Int -> Int -> IO (Maybe (Buffer, Int, Int, Int, Integer))
processImage raw inW inH dataOffset outW outH = do
  let inCount = inW * inH
  let outCount = outW * outH
  Just gray <- newBuffer (inCount * 8) | Nothing => pure Nothing
  Just resized <- newBuffer (outCount * 8) | Nothing => pure Nothing
  Just blurred <- newBuffer (outCount * 8) | Nothing => pure Nothing
  Just edges <- newBuffer (outCount * 8) | Nothing => pure Nothing
  buildGray raw dataOffset inCount gray 0
  resizeAll gray inW inH resized outW outH 0
  blurAll resized blurred outW outH 0
  (minV, maxV) <- sobelAll blurred edges outW outH 0 1.0e308 (-1.0e308)
  let headerStr = "P5\n" ++ show outW ++ " " ++ show outH ++ "\n255\n"
  let headerLen = cast {to=Int} (length headerStr)
  let totalBytes = headerLen + outCount
  Just outBuf <- newBuffer totalBytes | Nothing => pure Nothing
  writeBytesFromString outBuf 0 (fastUnpack headerStr)
  (minByte, maxByte, sumAcc) <- normalizeAll edges outBuf headerLen outCount minV (maxV - minV) 0 255 0 0
  pure (Just (outBuf, totalBytes, minByte, maxByte, sumAcc))
