module Main

import Code
import Data.List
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
      clean = if abs x < 1.0e-12 then 0.0 else x
      neg = clean < 0.0
      absX = if neg then negate clean else clean
      scaled = cast {to=Integer} (floor (absX * scale + 0.5))
      intPart = scaled `div` scaleInt
      fracPart = scaled `mod` scaleInt
      sign = if neg && scaled /= 0 then "-" else ""
  in sign ++ show intPart ++ "." ++ padLeftZero decimals (show fracPart)

processLine : String -> IO ()
processLine raw =
  let line = trim raw
  in if line == "" || isPrefixOf "#" line
       then pure ()
       else case evaluate line of
         Right val => putStrLn ("ok " ++ formatFixed 6 val)
         Left err => putStrLn ("error " ++ errorTag err)

processLines : List String -> IO ()
processLines [] = pure ()
processLines (l :: ls) = do
  processLine l
  processLines ls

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
  processLines (lines content)
