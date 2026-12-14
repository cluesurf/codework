{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}

module DependentFunctions (Nat (..), Vec (..), vhead, firstValue) where

data Nat = Z | S Nat

data Vec a (n :: Nat) where
  VNil :: Vec a 'Z
  VCons :: a -> Vec a n -> Vec a ('S n)

vhead :: Vec a ('S n) -> a
vhead (VCons x _) = x

firstValue :: Int
firstValue = vhead (VCons 10 (VCons 20 VNil))

-- Calling vhead VNil is rejected statically because 'Z /= 'S n.
