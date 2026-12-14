module Reexports where

open import Data.Bool using (if_then_else_)
open import Data.Integer using (ℤ; +_; -_; _≤?_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)
open import Relation.Nullary.Decidable using (does)

module MathInternal where
  clamp : ℤ → ℤ → ℤ → ℤ
  clamp x lo hi =
    if does (x ≤? lo) then lo
    else if does (hi ≤? x) then hi
    else x

module Prelude where
  open MathInternal public using (clamp)

open Prelude using (clamp)

highClamp : clamp (+ 15) (+ 0) (+ 10) ≡ + 10
highClamp = refl

lowClamp : clamp (- (+ 2)) (+ 0) (+ 10) ≡ + 0
lowClamp = refl
