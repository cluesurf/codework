{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}

module DependentPatternMatching (Nat (..), Vec (..), safeHead, headTen) where

data Nat = Z | S Nat

data Vec (n :: Nat) a where
  Nil :: Vec 'Z a
  Cons :: a -> Vec n a -> Vec ('S n) a

safeHead :: Vec ('S k) a -> a
safeHead (Cons x _) = x

headTen :: Int
headTen = safeHead (Cons 10 Nil)

-- Calling safeHead Nil fails at compile time because 'Z cannot unify with 'S k.
