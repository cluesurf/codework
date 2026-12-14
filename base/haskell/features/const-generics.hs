{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}
module ConstGenerics (Nat (..), FixedVec (..), vecHead, vecLength) where

data Nat = Z | S Nat

data FixedVec (n :: Nat) a where
  VNil :: FixedVec 'Z a
  VCons :: a -> FixedVec n a -> FixedVec ('S n) a

vecHead :: FixedVec ('S n) a -> a
vecHead (VCons first _) = first

vecLength :: FixedVec n a -> Int
vecLength VNil = 0
vecLength (VCons _ rest) = 1 + vecLength rest

main :: IO ()
main = do
  let values = VCons (1 :: Int) (VCons 2 (VCons 3 VNil))
  print (vecHead values, vecLength values)
