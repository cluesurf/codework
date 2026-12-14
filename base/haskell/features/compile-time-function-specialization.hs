{-# LANGUAGE AllowAmbiguousTypes, DataKinds, ExplicitNamespaces, KindSignatures #-}
{-# LANGUAGE ScopedTypeVariables, TypeApplications, TypeFamilies, TypeOperators, UndecidableInstances #-}
module CompileTimeFunctionSpecialization (powerFixed) where

import GHC.TypeLits (Nat, type (-))

data Peano = Zero | Succ Peano

type family ToPeano (n :: Nat) :: Peano where
  ToPeano 0 = 'Zero
  ToPeano n = 'Succ (ToPeano (n - 1))

class PowerPeano (p :: Peano) where
  powerPeano :: Int -> Int

instance PowerPeano 'Zero where
  {-# INLINE powerPeano #-}
  powerPeano _ = 1
instance PowerPeano p => PowerPeano ('Succ p) where
  {-# INLINE powerPeano #-}
  powerPeano base = base * powerPeano @p base

powerFixed :: forall n. PowerPeano (ToPeano n) => Int -> Int
{-# INLINE powerFixed #-}
powerFixed = powerPeano @(ToPeano n)

main :: IO ()
main = print (powerFixed @3 4, powerFixed @5 2)
