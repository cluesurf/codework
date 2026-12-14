module Main (main) where

import Code (topWords)
import qualified Data.ByteString as B
import qualified Data.ByteString.Char8 as BC
import Data.Maybe (fromMaybe)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Read (readMaybe)

main :: IO ()
main = do
  args <- getArgs
  (filePath, topN) <- case args of
    (p : t : _) -> return (p, max 0 (fromMaybe 10 (readMaybe t)))
    [p] -> return (p, 10)
    [] -> do
      hPutStrLn stderr "Usage: program <input_file> [top_n]"
      exitFailure
  content <- B.readFile filePath
  let (top, total, unique) = topWords content topN
  mapM_ (\(w, c) -> putStrLn (BC.unpack w ++ " " ++ show c)) top
  putStrLn ("total " ++ show total ++ " unique " ++ show unique)
