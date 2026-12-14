{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}

module DefinitionalEquality (Append, twoPlusThree, appendProof) where

import Data.Type.Equality ((:~:) (Refl))
import GHC.TypeLits (Nat, type (+))

type family Append (xs :: [Nat]) (ys :: [Nat]) :: [Nat] where
  Append '[] ys = ys
  Append (x ': xs) ys = x ': Append xs ys

twoPlusThree :: (2 + 3) :~: 5
twoPlusThree = Refl

appendProof :: Append '[1, 2] '[3] :~: '[1, 2, 3]
appendProof = Refl
