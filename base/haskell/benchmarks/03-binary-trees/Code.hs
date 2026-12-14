{-# LANGUAGE BangPatterns #-}

module Code (Tree (..), makeTree, checkTree, sumTrees) where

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
