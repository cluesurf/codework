{-# OPTIONS --erasure #-}
module QuantitativeBinders where

open import Data.Product using (_×_; _,_)
open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data FileHandle : Set where
  openHandle : String → FileHandle

data ClosedHandle : Set where
  closed : String → ClosedHandle

closeHandle : FileHandle → ClosedHandle
closeHandle (openHandle path) = closed path

-- `@0` erases `Tag` at runtime; `@ω` allows unrestricted reuse of `label`;
-- returning `ClosedHandle` enforces consuming `handle` along the call path.
consumeWithTag : (@0 Tag : Set) → FileHandle → (@ω label : String) → String × ClosedHandle
consumeWithTag _ handle label =
  (label ++ "-" ++ label) , closeHandle handle

sample : consumeWithTag String (openHandle "app.log") "log" ≡ ("log-log" , closed "app.log")
sample = refl
