-- Evaluate expressions live in Agda's interactive mode (`agda --interaction`
-- or `C-c C-n` in Emacs/VS Code agda-mode) against loaded module bindings:
--   C-c C-n  x * 2   ==>  42
module InteractiveRepl where

open import Data.Nat using (ℕ; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

x : ℕ
x = 21

doubled : ℕ
doubled = x * 2

checkDoubled : doubled ≡ 42
checkDoubled = refl
