{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}

-- Phil assurance kernel verification witness for unary addition identity and commutativity.
module Code
  ( Unary (..)
  , SUnary (..)
  , Add
  , addUnary
  , toInt
  , addZeroLeft
  , addZeroRight
  , addSuccRight
  , addCommutativity
  ) where

import Data.Type.Equality ((:~:) (Refl), sym, trans)

data Unary
  = Zero
  | Succ Unary
  deriving (Eq, Show)

data SUnary (n :: Unary) where
  SZero :: SUnary 'Zero
  SSucc :: SUnary n -> SUnary ('Succ n)

type family Add (a :: Unary) (b :: Unary) :: Unary where
  Add 'Zero b = b
  Add ('Succ a) b = 'Succ (Add a b)

addUnary :: Unary -> Unary -> Unary
addUnary Zero b = b
addUnary (Succ a) b = Succ (addUnary a b)

toInt :: Unary -> Int
toInt Zero = 0
toInt (Succ n) = 1 + toInt n

congSucc :: (a :~: b) -> ('Succ a :~: 'Succ b)
congSucc Refl = Refl

addZeroLeft :: SUnary a -> Add 'Zero a :~: a
addZeroLeft _ = Refl

addZeroRight :: SUnary a -> Add a 'Zero :~: a
addZeroRight SZero = Refl
addZeroRight (SSucc a) = congSucc (addZeroRight a)

addSuccRight :: SUnary a -> SUnary b -> Add a ('Succ b) :~: 'Succ (Add a b)
addSuccRight SZero _ = Refl
addSuccRight (SSucc a) b = congSucc (addSuccRight a b)

addCommutativity :: SUnary a -> SUnary b -> Add a b :~: Add b a
addCommutativity SZero b = sym (addZeroRight b)
addCommutativity (SSucc a) b =
  trans (congSucc (addCommutativity a b)) (sym (addSuccRight b a))
