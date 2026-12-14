{-# LANGUAGE DataKinds, GADTs, KindSignatures, TypeFamilies, TypeOperators #-}
module ProofExtraction (Nat (..), SNat (..), Leq, Max, maxNat, maxGeLeft) where
import Data.Type.Equality ((:~:) (Refl))

data Nat = Z | S Nat deriving (Eq, Show)
data SNat (n :: Nat) where
  SZ :: SNat 'Z
  SS :: SNat n -> SNat ('S n)

type family Leq (a :: Nat) (b :: Nat) :: Bool where
  Leq 'Z _ = 'True
  Leq ('S _) 'Z = 'False
  Leq ('S a) ('S b) = Leq a b

type family Max (a :: Nat) (b :: Nat) :: Nat where
  Max 'Z b = b
  Max a 'Z = a
  Max ('S a) ('S b) = 'S (Max a b)

-- Extracted computational function (all proof witnesses erased):
maxNat :: Nat -> Nat -> Nat
maxNat Z b = b
maxNat a Z = a
maxNat (S a) (S b) = S (maxNat a b)

leqRefl :: SNat n -> Leq n n :~: 'True
leqRefl SZ = Refl
leqRefl (SS n) = leqRefl n

maxGeLeft :: SNat a -> SNat b -> Leq a (Max a b) :~: 'True
maxGeLeft SZ _ = Refl
maxGeLeft (SS a) SZ = leqRefl a
maxGeLeft (SS a) (SS b) = maxGeLeft a b
