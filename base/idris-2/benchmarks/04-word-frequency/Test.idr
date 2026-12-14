module Main

import Code
import Data.Buffer
import Data.Maybe
import Data.String
import System
import System.File

parseCli : List String -> Maybe (String, Int)
parseCli (_ :: filePath :: topStr :: _) =
  let n = fromMaybe 10 (the (Maybe Int) (parseInteger (trim topStr)))
  in Just (filePath, if n < 0 then 0 else n)
parseCli (_ :: filePath :: Nil) = Just (filePath, 10)
parseCli _ = Nothing

printEntries : List (String, Int) -> IO ()
printEntries [] = pure ()
printEntries ((w, c) :: rest) = do
  putStrLn (w ++ " " ++ show c)
  printEntries rest

main : IO ()
main = do
  args <- getArgs
  Just (filePath, topN) <- pure (parseCli args)
    | Nothing => do
        putStrLn "Usage: program <input_file> [top_n]"
        exitFailure
  Right buf <- createBufferFromFile filePath
    | Left err => do
        putStrLn ("Failed to read file: " ++ show err)
        exitFailure
  len <- rawSize buf
  (top, total, unique) <- wordFrequencies buf len topN
  printEntries top
  putStrLn ("total " ++ show total ++ " unique " ++ show unique)
