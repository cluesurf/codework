module ExistentialPackaging where

open import Data.List using (List; []; _∷_; map)
open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String)

record Renderable : Set₁ where
  constructor pack
  field
    Carrier    : Set
    value      : Carrier
    renderItem : Carrier → String

renderAll : List Renderable → List String
renderAll = map (λ r → Renderable.renderItem r (Renderable.value r))

items : List Renderable
items =
  pack String "hi" (λ s → s) ∷
  pack ℕ 9 show ∷
  []

rendered : List String
rendered = renderAll items
