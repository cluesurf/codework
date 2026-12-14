{-# LANGUAGE DataKinds, GADTs, TypeOperators #-}
import Data.Type.Equality ((:~:)(Refl))

data Nat = Z | S Nat

data Vec (n :: Nat) a where
  VNil :: Vec 'Z a
  VCons :: a -> Vec n a -> Vec ('S n) a

transport :: n :~: m -> Vec n Int -> Vec m Int
transport Refl vec = vec
