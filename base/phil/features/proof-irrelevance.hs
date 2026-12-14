{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE PolyKinds #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE TypeOperators #-}

module ProofIrrelevance (Squash, Witness (..), irrel, transportIrrel) where

import Data.Type.Equality ((:~:) (Refl))

-- Collapse all proofs of a proposition into a single canonical witness.
type family Squash (proof :: k) :: () where
  Squash _ = '()

data Witness (u :: ()) = Witness deriving (Eq, Show)

irrel :: Squash p1 :~: Squash p2
irrel = Refl

transportIrrel :: (Witness (Squash p1) -> a) -> Witness (Squash p2) -> a
transportIrrel f witness = f witness
