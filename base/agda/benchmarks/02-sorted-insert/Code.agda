module Code where

data Nat : Set where
  zero : Nat
  suc  : Nat → Nat

data Bool : Set where
  true  : Bool
  false : Bool

open import Agda.Builtin.Equality public

data List (A : Set) : Set where
  []  : List A
  _∷_ : A → List A → List A

infixr 5 _∷_

data _⊎_ (A B : Set) : Set where
  inj₁ : A → A ⊎ B
  inj₂ : B → A ⊎ B

infixr 1 _⊎_

lessOrEqual : Nat → Nat → Bool
lessOrEqual zero    _       = true
lessOrEqual (suc _) zero    = false
lessOrEqual (suc x) (suc y) = lessOrEqual x y

lessOrEqual-total : ∀ x y → lessOrEqual x y ≡ false → lessOrEqual y x ≡ true
lessOrEqual-total zero    zero    ()
lessOrEqual-total zero    (suc _) ()
lessOrEqual-total (suc _) zero    refl = refl
lessOrEqual-total (suc x) (suc y) eq   = lessOrEqual-total x y eq

data Sorted : List Nat → Set where
  sorted-nil    : Sorted []
  sorted-single : ∀ x → Sorted (x ∷ [])
  sorted-cons   : ∀ {x y rest} → lessOrEqual x y ≡ true → Sorted (y ∷ rest) → Sorted (x ∷ y ∷ rest)

insert : Nat → List Nat → List Nat
insert x [] = x ∷ []
insert x (head ∷ tail) with lessOrEqual x head
... | true  = x ∷ head ∷ tail
... | false = head ∷ insert x tail

data Member (x : Nat) : List Nat → Set where
  here  : ∀ {tail} → Member x (x ∷ tail)
  there : ∀ {head tail} → Member x tail → Member x (head ∷ tail)

insert-sorted-helper :
  ∀ x a b rest →
  lessOrEqual x a ≡ false →
  lessOrEqual a b ≡ true →
  Sorted (insert x (b ∷ rest)) →
  Sorted (a ∷ insert x (b ∷ rest))
insert-sorted-helper x a b rest exa hab ih with lessOrEqual x b
... | true  = sorted-cons (lessOrEqual-total x a exa) ih
... | false = sorted-cons hab ih

insert-preserves-sorted : ∀ x xs → Sorted xs → Sorted (insert x xs)
insert-preserves-sorted x [] sorted-nil = sorted-single x
insert-preserves-sorted x (y ∷ []) (sorted-single .y) with lessOrEqual x y in eq
... | true  = sorted-cons eq (sorted-single y)
... | false = sorted-cons (lessOrEqual-total x y eq) (sorted-single x)
insert-preserves-sorted x (a ∷ b ∷ rest) (sorted-cons hab hrest) with lessOrEqual x a in eq
... | true  = sorted-cons eq (sorted-cons hab hrest)
... | false = insert-sorted-helper x a b rest eq hab (insert-preserves-sorted x (b ∷ rest) hrest)

insert-member-to : ∀ x y xs → Member y (insert x xs) → (y ≡ x) ⊎ Member y xs
insert-member-to x .x [] here = inj₁ refl
insert-member-to x y [] (there ())
insert-member-to x y (head ∷ tail) m with lessOrEqual x head
insert-member-to x .x (head ∷ tail) here | true = inj₁ refl
insert-member-to x y (head ∷ tail) (there m) | true = inj₂ m
insert-member-to x .head (head ∷ tail) here | false = inj₂ here
insert-member-to x y (head ∷ tail) (there m) | false with insert-member-to x y tail m
... | inj₁ eq = inj₁ eq
... | inj₂ mt = inj₂ (there mt)

insert-member-from : ∀ x y xs → (y ≡ x) ⊎ Member y xs → Member y (insert x xs)
insert-member-from x .x [] (inj₁ refl) = here
insert-member-from x y [] (inj₂ ())
insert-member-from x y (head ∷ tail) m with lessOrEqual x head
insert-member-from x .x (head ∷ tail) (inj₁ refl) | true = here
insert-member-from x y (head ∷ tail) (inj₂ m) | true = there m
insert-member-from x .x (head ∷ tail) (inj₁ refl) | false = there (insert-member-from x x tail (inj₁ refl))
insert-member-from x .head (head ∷ tail) (inj₂ here) | false = here
insert-member-from x y (head ∷ tail) (inj₂ (there m)) | false = there (insert-member-from x y tail (inj₂ m))
