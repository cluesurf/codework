module GeneralizedAlgebraicDataTypes where

open import Data.Bool using (Bool; true)
open import Data.Integer using (ℤ; +_; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data Expr : Set → Set where
  intLit  : ℤ → Expr ℤ
  boolLit : Bool → Expr Bool
  add     : Expr ℤ → Expr ℤ → Expr ℤ

eval : ∀ {A : Set} → Expr A → A
eval (intLit n)  = n
eval (boolLit b) = b
eval (add a b)   = eval a + eval b

sumExpr : eval (add (intLit (+ 2)) (intLit (+ 5))) ≡ + 7
sumExpr = refl

boolExpr : eval (boolLit true) ≡ true
boolExpr = refl
