module NamedArguments where

open import Data.Bool using (Bool; true; false; if_then_else_)
open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

connect : {host : String} {port : ℕ} {tls : Bool} → String
connect {host = h} {port = p} {tls = secure} =
  let scheme = if secure then "https" else "http"
  in scheme ++ "://" ++ h ++ ":" ++ show p

endpoint : String
endpoint = connect {tls = true} {port = 443} {host = "example.com"}

checkEndpoint : endpoint ≡ "https://example.com:443"
checkEndpoint = refl
