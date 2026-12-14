module DependentFunctions (Vec (..), vCons, vecHead) where

data Vec a = VNil | VCons a (Vec a)
  deriving (Eq, Show)

{-@ measure vlen @-}
{-@ vlen :: Vec a -> Nat @-}
vlen :: Vec a -> Int
vlen VNil         = 0
vlen (VCons _ xs) = 1 + vlen xs

{-@ type VecN a N = { v:Vec a | vlen v == N } @-}

{-@ vCons :: a -> xs:Vec a -> VecN a (vlen xs + 1) @-}
vCons :: a -> Vec a -> Vec a
vCons = VCons

-- Refinement workaround for dependent Pi-types: requires non-empty Vec (suc n).
{-@ vecHead :: { v:Vec a | vlen v > 0 } -> a @-}
vecHead :: Vec a -> a
vecHead (VCons x _) = x

-- Rejected statically by Liquid Haskell because vlen VNil == 0:
-- badHead = vecHead VNil

main :: IO ()
main = print (vecHead (vCons (10 :: Int) (vCons 20 VNil)))
