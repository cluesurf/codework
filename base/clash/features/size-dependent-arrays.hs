{-# LANGUAGE DataKinds #-}
module SizeDependentArrays where

import Clash.Prelude

dot :: KnownNat n => Vec n Double -> Vec n Double -> Double
dot a b = sum (zipWith (*) a b)

validDot :: Double
validDot = dot (1.0 :> 2.0 :> Nil) (3.0 :> 4.0 :> Nil)

-- Compile-time error: Couldn't match type '2' with '3'
-- invalidDot = dot (1.0 :> 2.0 :> Nil) (3.0 :> 4.0 :> 5.0 :> Nil)
