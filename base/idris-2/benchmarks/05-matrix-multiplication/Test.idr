module Main

import Code
import Data.Buffer
import Data.List
import Data.Maybe
import Data.String
import System
import System.File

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

fillMatrixBuffer : Buffer -> List String -> Int -> Int -> IO (Either String (List String))
fillMatrixBuffer buf toks idx count =
  if idx >= count
    then pure (Right toks)
    else case toks of
      [] => pure (Left "Truncated matrix data")
      (t :: rest) => case parseDouble t of
        Nothing => pure (Left ("Invalid float: " ++ t))
        Just v => do
          setDouble buf (idx * 8) v
          fillMatrixBuffer buf rest (idx + 1) count

main : IO ()
main = do
  args <- getArgs
  (_ :: filePath :: _) <- pure args
    | _ => do
        putStrLn "Usage: program <input_file>"
        exitFailure
  Right content <- readFile filePath
    | Left err => do
        putStrLn ("Failed to read file: " ++ show err)
        exitFailure
  let tokens = words content
  (nTok :: rest) <- pure tokens
    | [] => do
        putStrLn "Empty matrix file"
        exitFailure
  Just n <- pure (the (Maybe Int) (parseInteger nTok))
    | Nothing => do
        putStrLn "Invalid matrix size"
        exitFailure
  if n < 1
    then do
      putStrLn "Matrix size must be >= 1"
      exitFailure
    else pure ()
  let count = n * n
  Just aBuf <- newBuffer (count * 8)
    | Nothing => exitFailure
  Just bBuf <- newBuffer (count * 8)
    | Nothing => exitFailure
  Just cBuf <- newBuffer (count * 8)
    | Nothing => exitFailure
  Right rest2 <- fillMatrixBuffer aBuf rest 0 count
    | Left err => do
        putStrLn err
        exitFailure
  Right _ <- fillMatrixBuffer bBuf rest2 0 count
    | Left err => do
        putStrLn err
        exitFailure
  (tr, tot, c00, cmid, clast) <- multiplyAndSummarize aBuf bBuf cBuf n
  putStrLn ("size " ++ show n)
  putStrLn ("trace " ++ formatFixed 6 tr)
  putStrLn ("sum " ++ formatFixed 6 tot)
  putStrLn ("corners " ++ formatFixed 6 c00 ++ " " ++ formatFixed 6 cmid ++ " " ++ formatFixed 6 clast)
