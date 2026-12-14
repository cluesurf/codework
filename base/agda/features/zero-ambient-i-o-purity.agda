{-# OPTIONS --safe #-}
module ZeroAmbientIOPurity where

open import Data.Bool using (if_then_else_)
open import Data.Char using (Char; toLower; _==_)
open import Data.List using (List; []; _∷_; map; reverse)
open import Data.String using (String; toList; fromList)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Pure Agda modules cannot access clocks, files, or environment variables
-- because no ambient I/O primitives exist outside `IO`.
dropLeadingSpaces : List Char → List Char
dropLeadingSpaces []       = []
dropLeadingSpaces (c ∷ cs) = if c == ' ' then dropLeadingSpaces cs else c ∷ cs

trimSpaces : List Char → List Char
trimSpaces cs = reverse (dropLeadingSpaces (reverse (dropLeadingSpaces cs)))

normalizeName : String → String
normalizeName s = fromList (map toLower (trimSpaces (toList s)))

checkNormalized : normalizeName " Ada " ≡ "ada"
checkNormalized = refl
