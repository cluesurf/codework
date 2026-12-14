module Code where

import Prelude

data Tree
  = Leaf
  | Node Tree Tree

makeTree :: Int -> Tree
makeTree depth
  | depth <= 0 = Leaf
  | otherwise = Node (makeTree (depth - 1)) (makeTree (depth - 1))

checkTree :: Tree -> Int
checkTree Leaf = 1
checkTree (Node left right) = 1 + checkTree left + checkTree right

runIterations :: Int -> Int -> Int -> Int
runIterations remaining depth acc
  | remaining <= 0 = acc
  | otherwise =
      let tree = makeTree depth
      in runIterations (remaining - 1) depth (acc + checkTree tree)
