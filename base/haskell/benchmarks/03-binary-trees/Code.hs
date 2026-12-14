{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
{-# LANGUAGE BangPatterns #-}

module Code (Tree (..), makeTree, checkTree, sumTrees) where

data Tree = Leaf !Int | Node !Int !Tree !Tree

{-# NOINLINE makeTree #-}
makeTree :: Int -> Int -> Tree
makeTree !d !s
  | d <= 0 = Leaf s
  | otherwise = Node s (makeTree (d - 1) (s * 2 + 1)) (makeTree (d - 1) (s * 2 + 2))

{-# NOINLINE checkTree #-}
checkTree :: Tree -> Int
checkTree (Leaf !_) = 1
checkTree (Node !_ l r) = 1 + checkTree l + checkTree r

sumTrees :: Int -> Int -> Int
sumTrees !depth !iterations = go 0 depth 0
  where
    go :: Int -> Int -> Int -> Int
    go !i !d !acc
      | i >= iterations = acc
      | otherwise = go (i + 1) d (acc + checkTree (makeTree d i))
