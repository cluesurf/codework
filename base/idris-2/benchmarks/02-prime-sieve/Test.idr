module Main

import Code
import Data.Maybe
import Data.String
import System

parseLimit : List String -> Int
parseLimit (_ :: arg :: _) =
  let n = fromMaybe 1000000 (the (Maybe Int) (parseInteger (trim arg)))
  in if n < 0 then 0 else n
parseLimit _ = 1000000

main : IO ()
main = do
  args <- getArgs
  let limit = parseLimit args
  Just (count, lastPrime, total) <- sieve limit
    | Nothing => do
        putStrLn "Failed to allocate sieve buffer"
        exitFailure
  putStrLn (show count ++ " " ++ show lastPrime ++ " " ++ show total)
