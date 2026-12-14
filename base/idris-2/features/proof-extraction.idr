module ProofExtraction

import Data.Nat

record MaxResult (a, b : Nat) where
  constructor MkMaxResult
  value : Nat
  0 geLeft : LTE a value

lteRefl : (n : Nat) -> LTE n n
lteRefl Z = LTEZero
lteRefl (S k) = LTESucc (lteRefl k)

maxNat : (a, b : Nat) -> MaxResult a b
maxNat Z b = MkMaxResult b LTEZero
maxNat (S a) Z = MkMaxResult (S a) (lteRefl (S a))
maxNat (S a) (S b) =
  let MkMaxResult m witness = maxNat a b
  in MkMaxResult (S m) (LTESucc witness)

-- The 0-quantity `geLeft` proof is erased completely during code extraction.
extractedMax : Nat
extractedMax = (maxNat 3 8).value
