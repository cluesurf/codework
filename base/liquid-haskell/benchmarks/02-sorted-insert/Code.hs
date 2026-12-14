{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module Code where

data IntList = Nil | Cons Int IntList
  deriving (Eq, Show)

{-@ reflect isSorted @-}
isSorted :: IntList -> Bool
isSorted Nil = True
isSorted (Cons _ Nil) = True
isSorted (Cons x (Cons y rest)) = x <= y && isSorted (Cons y rest)

{-@ type SortedList = { xs:IntList | isSorted xs } @-}

{-@ reflect insertSorted @-}
insertSorted :: Int -> IntList -> IntList
insertSorted x Nil = Cons x Nil
insertSorted x (Cons headVal tailVal)
  | x <= headVal = Cons x (Cons headVal tailVal)
  | otherwise = Cons headVal (insertSorted x tailVal)

{-@ reflect member @-}
member :: Int -> IntList -> Bool
member _ Nil = False
member x (Cons headVal tailVal) = x == headVal || member x tailVal

{-@ insertPreservesSorted :: x:Int -> xs:SortedList -> { isSorted (insertSorted x xs) } @-}
insertPreservesSorted :: Int -> IntList -> ()
insertPreservesSorted _ Nil = ()
insertPreservesSorted _ (Cons _ Nil) = ()
insertPreservesSorted x (Cons a (Cons b rest))
  | x <= a = ()
  | otherwise = insertPreservesSorted x (Cons b rest)

{-@ insertMembership
      :: x:Int -> y:Int -> xs:IntList
      -> { member y (insertSorted x xs) <=> (y == x || member y xs) } @-}
insertMembership :: Int -> Int -> IntList -> ()
insertMembership _ _ Nil = ()
insertMembership x y (Cons headVal tailVal)
  | x <= headVal = ()
  | otherwise = insertMembership x y tailVal
