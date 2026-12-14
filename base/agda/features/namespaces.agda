module Namespaces where

open import Data.List using (List; []; _∷_)
open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

joinWith : String → List String → String
joinWith _   []             = ""
joinWith _   (x ∷ [])       = x
joinWith sep (x ∷ y ∷ rest) = x ++ sep ++ joinWith sep (y ∷ rest)

module Csv where
  format : List String → String
  format = joinWith ","

module Tsv where
  format : List String → String
  format = joinWith "\t"

csvCheck : Csv.format ("a" ∷ "b" ∷ []) ≡ "a,b"
csvCheck = refl

tsvCheck : Tsv.format ("a" ∷ "b" ∷ []) ≡ "a\tb"
tsvCheck = refl
