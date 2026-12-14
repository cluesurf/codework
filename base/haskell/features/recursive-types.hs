module RecursiveTypes (IntList (..), sumList) where

data IntList
  = Empty
  | Cons Int IntList
  deriving (Eq, Show)

sumList :: IntList -> Int
sumList Empty = 0
sumList (Cons headValue tailList) = headValue + sumList tailList

main :: IO ()
main = do
  print (sumList (Cons 1 (Cons 2 (Cons 3 Empty))))
  print (sumList Empty)
