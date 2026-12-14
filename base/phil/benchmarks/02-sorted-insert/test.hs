{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}

module Main (main) where

import Code
  ( Insert
  , Member (..)
  , Nat (..)
  , SList (..)
  , SNat (..)
  , Sorted (..)
  , insertMemberFrom
  , insertMemberTo
  , insertPreservesSorted
  , insertSorted
  )
import Data.Type.Equality ((:~:) (Refl))

n1 :: SNat ('S 'Z)
n1 = SS SZ

n2 :: SNat ('S ('S 'Z))
n2 = SS (SS SZ)

n3 :: SNat ('S ('S ('S 'Z)))
n3 = SS (SS (SS SZ))

baseList :: SList '[ 'S 'Z, 'S ('S ('S 'Z)) ]
baseList = SCons n1 (SCons n3 SNil)

baseSorted :: Sorted '[ 'S 'Z, 'S ('S ('S 'Z)) ]
baseSorted = SortedCons n1 n3 (SortedSingle n3)

insertedSorted :: Sorted (Insert ('S ('S 'Z)) '[ 'S 'Z, 'S ('S ('S 'Z)) ])
insertedSorted = insertPreservesSorted n2 baseSorted

insertedHasTwo :: Member ('S ('S 'Z)) (Insert ('S ('S 'Z)) '[ 'S 'Z, 'S ('S ('S 'Z)) ])
insertedHasTwo = insertMemberTo n2 n2 baseList (Left Refl)

insertedHasThree :: Member ('S ('S ('S 'Z))) (Insert ('S ('S 'Z)) '[ 'S 'Z, 'S ('S ('S 'Z)) ])
insertedHasThree = insertMemberTo n2 n3 baseList (Right (There Here))

main :: IO ()
main = do
  let _ = insertedSorted
      checked = insertMemberFrom n2 n2 baseList insertedHasTwo
      _ = insertedHasThree
      runtimeResult = insertSorted (S (S Z)) [S Z, S (S (S Z))]
  case checked of
    Left Refl ->
      if runtimeResult == [S Z, S (S Z), S (S (S Z))]
        then putStrLn "sorted_insert verified"
        else fail "sorted_insert runtime check failed"
    Right _ -> fail "expected inserted element witness"
