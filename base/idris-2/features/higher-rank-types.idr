module HigherRankTypes

applyToBoth : ({0 a : Type} -> List a -> Nat) -> List Int -> List String -> (Nat, Nat)
applyToBoth transform numbers words = (transform numbers, transform words)

lengths : (Nat, Nat)
lengths = applyToBoth length [1, 2, 3] ["a", "b"]
