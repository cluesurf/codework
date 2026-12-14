module Records where

open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Book : Set where
  field
    title : String
    pages : ℕ

sicp : Book
sicp = record { title = "SICP" ; pages = 657 }

summary : Book → String
summary b = Book.title b ++ " (" ++ show (Book.pages b) ++ " pages)"

checkSummary : summary sicp ≡ "SICP (657 pages)"
checkSummary = refl
