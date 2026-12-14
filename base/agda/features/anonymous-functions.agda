module AnonymousFunctions where

open import Data.Nat using (ℕ; _+_)

makeAdder : ℕ → (ℕ → ℕ)
makeAdder step = λ value → value + step

result : ℕ
result = makeAdder 5 7
