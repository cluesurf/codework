{-# LANGUAGE DataKinds #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE KindSignatures #-}
module IndexedFamilies (Nat (..), Even (..), evenFour) where

import Data.Kind (Type)

data Nat = Z | S Nat

data Even :: Nat -> Type where
  EvZero :: Even 'Z
  EvStep :: Even n -> Even ('S ('S n))

evenFour :: Even ('S ('S ('S ('S 'Z))))
evenFour = EvStep (EvStep EvZero)

-- Even 3 is uninhabited because no constructor applies:
-- evenThree :: Even ('S ('S ('S 'Z)))

main :: IO ()
main = case evenFour of
  EvStep (EvStep EvZero) -> putStrLn "Even 4 verified"
