-- Official Agda LSP server (`agda-language-server`) serves live hover types,
-- go-to-definition, and goal inspection inside VS Code, Neovim, and Emacs.
-- Hovering `greet` reports `greet : String → String` and its source span.
module LanguageServer where

open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

greet : String → String
greet name = "Hello, " ++ name ++ "!"

example : greet "Ada" ≡ "Hello, Ada!"
example = refl
