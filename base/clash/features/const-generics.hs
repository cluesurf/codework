{-# LANGUAGE DataKinds #-}
{-# LANGUAGE TypeOperators #-}
module ConstGenerics where

import Clash.Prelude

newtype FixedVec (n :: Nat) a = FixedVec (Vec n a)

safeHead :: FixedVec (n + 1) a -> a
safeHead (FixedVec (x :> _)) = x

sampleVec :: FixedVec 3 (Unsigned 8)
sampleVec = FixedVec (10 :> 20 :> 30 :> Nil)

firstElem :: Unsigned 8
firstElem = safeHead sampleVec
