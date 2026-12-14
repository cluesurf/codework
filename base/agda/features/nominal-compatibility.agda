module NominalCompatibility where

open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String; _++_)

record Account : Set where
  constructor mkAccount
  field
    id : ℕ

record Customer : Set where
  constructor mkCustomer
  field
    id : ℕ

closeAccount : Account → String
closeAccount account = "closed-" ++ show (Account.id account)

closed : String
closed = closeAccount (mkAccount 1)
-- Calling `closeAccount (mkCustomer 1)` is a compile-time nominal type error.
