module Code where

data Nat : Set where
  zero : Nat
  suc  : Nat → Nat

data _≡_ {A : Set} (x : A) : A → Set where
  refl : x ≡ x

infix 4 _≡_

cong : ∀ {A B : Set} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
cong f refl = refl

trans : ∀ {A : Set} {x y z : A} → x ≡ y → y ≡ z → x ≡ z
trans refl q = q

sym : ∀ {A : Set} {x y : A} → x ≡ y → y ≡ x
sym refl = refl

_+_ : Nat → Nat → Nat
zero  + b = b
suc a + b = suc (a + b)

infixl 6 _+_

add-zero-left : ∀ a → zero + a ≡ a
add-zero-left a = refl

add-zero-right : ∀ a → a + zero ≡ a
add-zero-right zero    = refl
add-zero-right (suc a) = cong suc (add-zero-right a)

add-suc-right : ∀ a b → a + suc b ≡ suc (a + b)
add-suc-right zero    b = refl
add-suc-right (suc a) b = cong suc (add-suc-right a b)

add-commutativity : ∀ a b → a + b ≡ b + a
add-commutativity zero    b = sym (add-zero-right b)
add-commutativity (suc a) b = trans (cong suc (add-commutativity a b)) (sym (add-suc-right b a))
