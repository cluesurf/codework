{-# LANGUAGE DataKinds, GADTs, KindSignatures #-}

module DependentPairs (Nat (..), SNat (..), Vec (..), SigmaVec (..), filterPos, toList) where

data Nat = Z | S Nat

data SNat (n :: Nat) where
  SZ :: SNat 'Z
  SS :: SNat n -> SNat ('S n)

data Vec (n :: Nat) a where
  VNil :: Vec 'Z a
  VCons :: a -> Vec n a -> Vec ('S n) a

data SigmaVec a where
  MkSigmaVec :: SNat n -> Vec n a -> SigmaVec a

filterPos :: [Int] -> SigmaVec Int
filterPos [] = MkSigmaVec SZ VNil
filterPos (x : xs) =
  case filterPos xs of
    MkSigmaVec k rest
      | x > 0 -> MkSigmaVec (SS k) (VCons x rest)
      | otherwise -> MkSigmaVec k rest

toList :: Vec n a -> [a]
toList VNil = []
toList (VCons x xs) = x : toList xs
