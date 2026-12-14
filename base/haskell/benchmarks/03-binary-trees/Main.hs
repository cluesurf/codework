{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Data.Bits (shiftL)
import Data.Maybe (fromMaybe)
import System.Environment (getArgs)
import Text.Read (readMaybe)

data Tree = Leaf | Node !Tree !Tree

{-# NOINLINE makeTree #-}
makeTree :: Int -> Tree
makeTree !d
  | d <= 0 = Leaf
  | otherwise = Node (makeTree (d - 1)) (makeTree (d - 1))

checkTree :: Tree -> Int
checkTree Leaf = 1
checkTree (Node l r) = 1 + checkTree l + checkTree r

sumTrees :: Int -> Int -> Int
sumTrees !depth !iterations = go 0 depth 0
  where
    go :: Int -> Int -> Int -> Int
    go !i !d !acc
      | i >= iterations = acc
      | otherwise = go (i + 1) d (acc + checkTree (makeTree d))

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
      !stretchCheck = checkTree (makeTree stretchDepth)
  putStrLn ("stretch tree of depth " ++ show stretchDepth ++ "\t check: " ++ show stretchCheck)
  let !longLived = makeTree effectiveMax
  runDepths minDepth effectiveMax minDepth
  putStrLn ("long lived tree of depth " ++ show effectiveMax ++ "\t check: " ++ show (checkTree longLived))
