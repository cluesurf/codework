module LogicVariables (append, solveSuffix) where

append :: [a] -> [a] -> [a]
append []     ys = ys
append (x:xs) ys = x : append xs ys

solveSuffix :: [Int]
solveSuffix | append [1, 2] target =:= [1, 2, 3, 4] = target
  where target free

main :: IO ()
main = print solveSuffix
