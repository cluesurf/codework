{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Code (checkTree, makeTree, sumTrees)
import Data.Bits (shiftL)
import Data.Maybe (fromMaybe)
import System.Environment (getArgs)
import Text.Read (readMaybe)

runDepths :: Int -> Int -> Int -> IO ()
runDepths !minDepth !effectiveMax !depth
  | depth > effectiveMax = return ()
  | otherwise = do
      let !iterations = 1 `shiftL` (effectiveMax - depth + minDepth)
          !total = sumTrees depth iterations
      putStrLn (show iterations ++ "\t trees of depth " ++ show depth ++ "\t check: " ++ show total)
      runDepths minDepth effectiveMax (depth + 2)

main :: IO ()
main = do
  args <- getArgs
  let requested = case args of
        (s : _) -> fromMaybe 14 (readMaybe s)
        [] -> 14
      minDepth = 4
      effectiveMax = max (minDepth + 2) requested
      stretchDepth = effectiveMax + 1
      !stretchCheck = checkTree (makeTree stretchDepth 0)
  putStrLn ("stretch tree of depth " ++ show stretchDepth ++ "\t check: " ++ show stretchCheck)
  let !longLived = makeTree effectiveMax 1
  runDepths minDepth effectiveMax minDepth
  putStrLn ("long lived tree of depth " ++ show effectiveMax ++ "\t check: " ++ show (checkTree longLived))
