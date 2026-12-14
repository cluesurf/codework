{-# LANGUAGE DataKinds #-}
{-# LANGUAGE EmptyCase #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}

-- Phil assurance kernel verification witness for sorted insertion and membership preservation.
module Code
  ( Nat (..)
  , SNat (..)
  , SList (..)
  , Leq
  , Insert
  , LeqProof (..)
  , Sorted (..)
  , Member (..)
  , decideLeq
  , insertSorted
  , insertPreservesSorted
  , insertMemberFrom
  , insertMemberTo
  ) where

import Data.Type.Equality ((:~:) (Refl))

data Nat
  = Z
  | S Nat
  deriving (Eq, Ord, Show)

data SNat (n :: Nat) where
  SZ :: SNat 'Z
  SS :: SNat n -> SNat ('S n)

data SList (xs :: [Nat]) where
  SNil :: SList '[]
  SCons :: SNat x -> SList xs -> SList (x ': xs)

type family Leq (x :: Nat) (y :: Nat) :: Bool where
  Leq 'Z y = 'True
  Leq ('S x) 'Z = 'False
  Leq ('S x) ('S y) = Leq x y

type family IfBool (b :: Bool) (t :: [Nat]) (f :: [Nat]) :: [Nat] where
  IfBool 'True t f = t
  IfBool 'False t f = f

type family Insert (x :: Nat) (xs :: [Nat]) :: [Nat] where
  Insert x '[] = '[x]
  Insert x (h ': t) = IfBool (Leq x h) (x ': h ': t) (h ': Insert x t)

data LeqProof (x :: Nat) (y :: Nat) where
  LeqTrue :: (Leq x y ~ 'True) => LeqProof x y
  LeqFalse :: (Leq x y ~ 'False, Leq y x ~ 'True) => LeqProof x y

decideLeq :: SNat x -> SNat y -> LeqProof x y
decideLeq SZ _ = LeqTrue
decideLeq (SS _) SZ = LeqFalse
decideLeq (SS x) (SS y) =
  case decideLeq x y of
    LeqTrue -> LeqTrue
    LeqFalse -> LeqFalse

data Sorted (xs :: [Nat]) where
  SortedNil :: Sorted '[]
  SortedSingle :: SNat x -> Sorted '[x]
  SortedCons :: (Leq x y ~ 'True) => SNat x -> SNat y -> Sorted (y ': rest) -> Sorted (x ': y ': rest)

data Member (x :: Nat) (xs :: [Nat]) where
  Here :: Member x (x ': xs)
  There :: Member x xs -> Member x (y ': xs)

insertSorted :: Nat -> [Nat] -> [Nat]
insertSorted x [] = [x]
insertSorted x (h : t)
  | x <= h = x : h : t
  | otherwise = h : insertSorted x t

insertPreservesSorted :: SNat x -> Sorted xs -> Sorted (Insert x xs)
insertPreservesSorted x SortedNil = SortedSingle x
insertPreservesSorted x (SortedSingle y) =
  case decideLeq x y of
    LeqTrue -> SortedCons x y (SortedSingle y)
    LeqFalse -> SortedCons y x (SortedSingle x)
insertPreservesSorted x (SortedCons a b rest) =
  case decideLeq x a of
    LeqTrue -> SortedCons x a (SortedCons a b rest)
    LeqFalse ->
      let ih = insertPreservesSorted x rest
      in case decideLeq x b of
           LeqTrue -> SortedCons a x ih
           LeqFalse -> SortedCons a b ih

insertMemberFrom
  :: SNat x
  -> SNat y
  -> SList xs
  -> Member y (Insert x xs)
  -> Either (y :~: x) (Member y xs)
insertMemberFrom _ _ SNil Here = Left Refl
insertMemberFrom _ _ SNil (There m) = case m of {}
insertMemberFrom x y (SCons h t) mem =
  case decideLeq x h of
    LeqTrue ->
      case mem of
        Here -> Left Refl
        There rest -> Right rest
    LeqFalse ->
      case mem of
        Here -> Right Here
        There rest ->
          case insertMemberFrom x y t rest of
            Left eq -> Left eq
            Right prev -> Right (There prev)

insertMemberTo
  :: SNat x
  -> SNat y
  -> SList xs
  -> Either (y :~: x) (Member y xs)
  -> Member y (Insert x xs)
insertMemberTo _ _ SNil (Left Refl) = Here
insertMemberTo _ _ SNil (Right m) = case m of {}
insertMemberTo x y (SCons h t) choice =
  case decideLeq x h of
    LeqTrue ->
      case choice of
        Left Refl -> Here
        Right m -> There m
    LeqFalse ->
      case choice of
        Left Refl -> There (insertMemberTo x y t (Left Refl))
        Right Here -> Here
        Right (There m) -> There (insertMemberTo x y t (Right m))
