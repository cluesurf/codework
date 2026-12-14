module StructuralEquality (Node (..)) where

data Node = Node String [Int]
  deriving (Eq, Show)

main :: IO ()
main = do
  let left  = Node "a" [1, 2]
      right = Node "a" [1, 2]
      other = Node "a" [1, 3]
  print (left == right)
  print (left == other)
