module PolymorphicRecursion (Nest (..), depth) where

data Nest a = Leaf a | Branch (Nest (a, a))
  deriving (Eq, Show)

{-@ depth :: Nest a -> Nat @-}
depth :: Nest a -> Int
depth (Leaf _)        = 0
depth (Branch nested) = 1 + depth nested

main :: IO ()
main = do
  print (depth (Leaf (1 :: Int)))
  print (depth (Branch (Branch (Leaf ((1 :: Int, 2), (3, 4))))))
