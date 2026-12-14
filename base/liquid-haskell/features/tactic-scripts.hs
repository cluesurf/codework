{-@ LIQUID "--reflection" @-}
{-@ LIQUID "--ple" @-}

module TacticScripts (Peano (..), addPeano, addZero) where

import Language.Haskell.Liquid.ProofCombinators

data Peano = Zero | Succ Peano
  deriving (Eq, Show)

{-@ reflect addPeano @-}
addPeano :: Peano -> Peano -> Peano
addPeano Zero     b = b
addPeano (Succ a) b = Succ (addPeano a b)

{-@ addZero :: n:Peano -> { addPeano n Zero == n } @-}
addZero :: Peano -> Proof
addZero Zero =
  addPeano Zero Zero
    === Zero
    *** QED
addZero (Succ n) =
  addPeano (Succ n) Zero
    === Succ (addPeano n Zero) ? addZero n
    === Succ n
    *** QED
