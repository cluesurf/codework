module Test where

open import Code

one : Nat
one = suc zero

three : Nat
three = suc (suc (suc zero))

five : Nat
five = suc (suc three)

sample : List Nat
sample = one ∷ five ∷ []

sample-sorted : Sorted sample
sample-sorted = sorted-cons refl (sorted-single five)

check-sorted : Sorted (insert three sample)
check-sorted = insert-preserves-sorted three sample sample-sorted

check-inserted-present : Member three (insert three sample)
check-inserted-present = insert-member-from three three sample (inj₁ refl)

check-existing-preserved : Member five (insert three sample)
check-existing-preserved = insert-member-from three five sample (inj₂ (there here))

check-value : insert three sample ≡ one ∷ three ∷ five ∷ []
check-value = refl
