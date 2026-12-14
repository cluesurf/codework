module Code

public export
data Tree = Leaf | Node Tree Tree

export
makeTree : Int -> Tree
makeTree d =
  if d <= 0
    then Leaf
    else Node (makeTree (d - 1)) (makeTree (d - 1))

export
checkTree : Tree -> Int
checkTree Leaf = 1
checkTree (Node l r) = 1 + checkTree l + checkTree r

export
pow2 : Int -> Int
pow2 n = go n 1
  where
    go : Int -> Int -> Int
    go k acc = if k <= 0 then acc else go (k - 1) (acc * 2)

export
sumTrees : Int -> Int -> Int
sumTrees depth iterations = go 0 0
  where
    go : Int -> Int -> Int
    go i acc =
      if i >= iterations
        then acc
        else go (i + 1) (acc + checkTree (makeTree depth))
