module PolymorphicRecursion (Nest (..), depth) where

data Nest a
  = Leaf a
  | Branch (Nest (a, a))

depth :: Nest a -> Int
depth (Leaf _) = 0
depth (Branch nested) = 1 + depth nested

main :: IO ()
main = do
  print (depth (Leaf (1 :: Int)))
  print (depth (Branch (Branch (Leaf (((1, 2), (3, 4)) :: ((Int, Int), (Int, Int)))))))
