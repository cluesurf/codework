module TypeInference where

open import Data.List using (List; []; _∷_; map; sum)
open import Data.Nat using (ℕ; _*_)

total : ℕ
total =
  let items   = 1 ∷ 2 ∷ 3 ∷ []
      doubled = map (λ x → x * 2) items
  in sum doubled
