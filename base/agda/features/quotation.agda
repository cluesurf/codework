module Quotation where

open import Agda.Builtin.Bool using (Bool; true; false)
open import Agda.Builtin.Nat using (Nat; zero; suc; _+_)
open import Agda.Builtin.Reflection using (Term; def; quoteTerm; primQNameEquality)
open import Data.List using (length)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- `quoteTerm` preserves the unevaluated syntax tree `(1 + 2)` instead of `3`.
form : Term
form = quoteTerm (1 + 2)

arityPlusHead : Term → Nat
arityPlusHead (def _ args) = suc (length args)
arityPlusHead _            = zero

startsWithPlus : Term → Bool
startsWithPlus (def name _) = primQNameEquality name (quote _+_)
startsWithPlus _            = false

checkSize : arityPlusHead form ≡ 3
checkSize = refl

checkHead : startsWithPlus form ≡ true
checkHead = refl
