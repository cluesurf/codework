module Main

import Data.Buffer
import Data.List
import Data.Maybe
import Data.String
import System
import System.File

isPnmWs : Bits8 -> Bool
isPnmWs b = b == 32 || b == 9 || b == 10 || b == 13

skipWs : Buffer -> Int -> Int -> IO Int
skipWs buf len i =
  if i >= len
    then pure i
    else do
      b <- getBits8 buf i
      if isPnmWs b then skipWs buf len (i + 1) else pure i

skipLine : Buffer -> Int -> Int -> IO Int
skipLine buf len i =
  if i >= len
    then pure i
    else do
      b <- getBits8 buf i
      if b == 10 then pure (i + 1) else skipLine buf len (i + 1)

readTokenBytes : Buffer -> Int -> Int -> List Char -> IO (String, Int)
readTokenBytes buf len i acc =
  if i >= len
    then pure (fastPack (reverse acc), i)
    else do
      b <- getBits8 buf i
      if isPnmWs b || b == 35
        then pure (fastPack (reverse acc), i)
        else readTokenBytes buf len (i + 1) (chr (cast {to=Int} b) :: acc)

readHeaderTokens : Buffer -> Int -> Int -> List String -> IO (Either String (Int, Int, Int))
readHeaderTokens buf len i toks =
  if length toks >= 4
    then case reverse toks of
      (magic :: wStr :: hStr :: maxStr :: _) =>
        if magic /= "P6"
          then pure (Left "Invalid P6 header")
          else case (the (Maybe Int) (parseInteger wStr),
                     the (Maybe Int) (parseInteger hStr),
                     the (Maybe Int) (parseInteger maxStr)) of
            (Just w, Just h, Just 255) => pure (Right (w, h, i + 1))
            _ => pure (Left "Invalid P6 dimensions or maxval")
      _ => pure (Left "Malformed P6 header")
    else do
      j <- skipWs buf len i
      if j >= len
        then pure (Left "Unexpected EOF in P6 header")
        else do
          b <- getBits8 buf j
          if b == 35
            then do
              k <- skipLine buf len j
              readHeaderTokens buf len k toks
            else do
              (tok, nextI) <- readTokenBytes buf len j []
              if tok == ""
                then pure (Left "Empty token in P6 header")
                else readHeaderTokens buf len nextI (tok :: toks)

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

pow10Int : Int -> Integer
pow10Int n = go n 1
  where
    go : Int -> Integer -> Integer
    go k acc = if k <= 0 then acc else go (k - 1) (acc * 10)

padLeftZero : Int -> String -> String
padLeftZero width s =
  let len = cast {to=Int} (length s)
  in if len >= width
       then s
       else fastPack (replicate (cast {to=Nat} (width - len)) '0') ++ s

formatFixed : Int -> Double -> String
formatFixed decimals x =
  let scaleInt = pow10Int decimals
      scale = cast {to=Double} scaleInt
      neg = x < 0.0
      absX = if neg then negate x else x
      scaled = cast {to=Integer} (floor (absX * scale + 0.5))
      intPart = scaled `div` scaleInt
      fracPart = scaled `mod` scaleInt
      sign = if neg && scaled /= 0 then "-" else ""
  in sign ++ show intPart ++ "." ++ padLeftZero decimals (show fracPart)

parseCli : List String -> Maybe (String, String, Int, Int)
parseCli (_ :: inPath :: outPath :: wStr :: hStr :: _) =
  case (the (Maybe Int) (parseInteger (trim wStr)),
        the (Maybe Int) (parseInteger (trim hStr))) of
    (Just w, Just h) => if w > 0 && h > 0 then Just (inPath, outPath, w, h) else Nothing
    _ => Nothing
parseCli _ = Nothing

main : IO ()
main = do
  args <- getArgs
  Just (inputPath, outputPath, outW, outH) <- pure (parseCli args)
    | Nothing => do
        putStrLn "Usage: program <in.ppm> <out.pgm> <w> <h> [workers]"
        exitFailure
  Right raw <- createBufferFromFile inputPath
    | Left err => do
        putStrLn ("Failed to read PPM: " ++ show err)
        exitFailure
  rawLen <- rawSize raw
  Right (inW, inH, dataOffset) <- readHeaderTokens raw rawLen 0 []
    | Left err => do
        putStrLn err
        exitFailure
  let inCount = inW * inH
  if rawLen < dataOffset + inCount * 3
    then do
      putStrLn "Truncated P6 pixel payload"
      exitFailure
    else pure ()
  let outCount = outW * outH
  Just gray <- newBuffer (inCount * 8) | Nothing => exitFailure
  Just resized <- newBuffer (outCount * 8) | Nothing => exitFailure
  Just blurred <- newBuffer (outCount * 8) | Nothing => exitFailure
  Just edges <- newBuffer (outCount * 8) | Nothing => exitFailure
  buildGray raw dataOffset inCount gray 0
  resizeAll gray inW inH resized outW outH 0
  blurAll resized blurred outW outH 0
  (minV, maxV) <- sobelAll blurred edges outW outH 0 1.0e308 (-1.0e308)
  let headerStr = "P5\n" ++ show outW ++ " " ++ show outH ++ "\n255\n"
  let headerLen = cast {to=Int} (length headerStr)
  let totalBytes = headerLen + outCount
  Just outBuf <- newBuffer totalBytes | Nothing => exitFailure
  writeBytesFromString outBuf 0 (fastUnpack headerStr)
  (minByte, maxByte, sumAcc) <- normalizeAll edges outBuf headerLen outCount minV (maxV - minV) 0 255 0 0
  Right () <- writeBufferToFile outputPath outBuf totalBytes
    | Left err => do
        putStrLn ("Failed to write PGM: " ++ show err)
        exitFailure
  let mean = cast {to=Double} sumAcc / cast {to=Double} outCount
  putStrLn ("dimensions " ++ show outW ++ "x" ++ show outH ++ " min " ++ show minByte ++ " max " ++ show maxByte ++ " mean " ++ formatFixed 4 mean ++ " sum " ++ show sumAcc)
