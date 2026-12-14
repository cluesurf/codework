{-# LANGUAGE BlockArguments #-}
import Hout

addZero :: Lemma (Forall n (Add n Zero :=: n))
addZero = Proof do
  n <- introForall
  induction n
    (refl)
    (\k ih -> do
      rewrite ih
      refl)
