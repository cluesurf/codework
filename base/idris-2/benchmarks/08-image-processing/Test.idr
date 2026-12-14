module Main

import Code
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
  Just (outBuf, totalBytes, minByte, maxByte, sumAcc) <- processImage raw inW inH dataOffset outW outH
    | Nothing => exitFailure
  Right () <- writeBufferToFile outputPath outBuf totalBytes
    | Left err => do
        putStrLn ("Failed to write PGM: " ++ show err)
        exitFailure
  let mean = cast {to=Double} sumAcc / cast {to=Double} (outW * outH)
  putStrLn ("dimensions " ++ show outW ++ "x" ++ show outH ++ " min " ++ show minByte ++ " max " ++ show maxByte ++ " mean " ++ formatFixed 4 mean ++ " sum " ++ show sumAcc)
