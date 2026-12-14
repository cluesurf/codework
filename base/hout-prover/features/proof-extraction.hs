{-# LANGUAGE BlockArguments #-}
import Hout

data Nat = Z | S Nat deriving (Eq, Show)

maxNat :: Nat -> Nat -> Nat
maxNat Z b = b
maxNat a Z = a
maxNat (S a) (S b) = S (maxNat a b)

-- Proof terms live solely at the Lemma type level and are erased from compiled code.
maxGeLeft :: Lemma (Forall a (Forall b (Ge (Max a b) a)))
maxGeLeft = Proof do
  a <- introForall
  b <- introForall
  exact (geMaxLeft a b)

main :: IO ()
main = print (maxNat (S (S Z)) (S Z))
