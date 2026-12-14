module IndexedFamilies where

open import Data.Empty using (⊥)
open import Data.Nat using (ℕ; suc)

data Even : ℕ → Set where
  evZero : Even 0
  evStep : ∀ {n} → Even n → Even (suc (suc n))

evenFour : Even 4
evenFour = evStep (evStep evZero)

-- No constructor produces `Even 1`, so `Even 3` is provably uninhabited.
notEvenThree : Even 3 → ⊥
notEvenThree (evStep ())
