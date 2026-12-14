module Main

import Code
import Data.Maybe
import Data.String
import System

runDepths : Int -> Int -> Int -> IO ()
runDepths minDepth effectiveMax depth =
  if depth > effectiveMax
    then pure ()
    else do
      let iterations = pow2 (effectiveMax - depth + minDepth)
      let total = sumTrees depth iterations
      putStrLn (show iterations ++ "\t trees of depth " ++ show depth ++ "\t check: " ++ show total)
      runDepths minDepth effectiveMax (depth + 2)

parseRequestedDepth : List String -> Int
parseRequestedDepth (_ :: arg :: _) =
  fromMaybe 14 (the (Maybe Int) (parseInteger (trim arg)))
parseRequestedDepth _ = 14

main : IO ()
main = do
  args <- getArgs
  let requested = parseRequestedDepth args
  let minDepth = 4
  let effectiveMax = max (minDepth + 2) requested
  let stretchDepth = effectiveMax + 1
  let stretchCheck = checkTree (makeTree stretchDepth)
  putStrLn ("stretch tree of depth " ++ show stretchDepth ++ "\t check: " ++ show stretchCheck)
  let longLived = makeTree effectiveMax
  runDepths minDepth effectiveMax minDepth
  putStrLn ("long lived tree of depth " ++ show effectiveMax ++ "\t check: " ++ show (checkTree longLived))
