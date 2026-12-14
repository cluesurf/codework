module RecursiveTypes (IntList (..), sumList) where

data IntList = Empty | Cons Int IntList
  deriving (Eq, Show)

{-@ measure listLen @-}
{-@ listLen :: IntList -> Nat @-}
listLen :: IntList -> Int
listLen Empty       = 0
listLen (Cons _ xs) = 1 + listLen xs

{-@ sumList :: xs:IntList -> Int / [listLen xs] @-}
sumList :: IntList -> Int
sumList Empty       = 0
sumList (Cons x xs) = x + sumList xs

main :: IO ()
main = do
  print (sumList (Cons 1 (Cons 2 (Cons 3 Empty))))
  print (sumList Empty)
