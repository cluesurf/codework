module Main (main) where

import Code (errorTag, evaluate)
import Data.Char (isSpace)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Printf (printf)

trim :: String -> String
trim = dropWhile isSpace . reverse . dropWhile isSpace . reverse

cleanZero :: Double -> Double
cleanZero x
  | abs x < 1e-12 = 0.0
  | x < 0.0 && x > -0.5e-6 = 0.0
  | otherwise = x

processLine :: String -> IO ()
processLine raw =
  let line = trim raw
  in if null line || head line == '#'
       then return ()
       else case evaluate line of
         Right val -> printf "ok %.6f\n" (cleanZero val)
         Left err -> putStrLn ("error " ++ errorTag err)

main :: IO ()
main = do
  args <- getArgs
  filePath <- case args of
    (p : _) -> return p
    [] -> do
      hPutStrLn stderr "Usage: program <input_file>"
      exitFailure
  content <- readFile filePath
  mapM_ processLine (lines content)
