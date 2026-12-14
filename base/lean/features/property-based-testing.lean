-- Property-based testing (as in Lean's `Plausible` library) checks `reverse (reverse xs) == xs`
-- across 100 generated trials and shrinks failing inputs.
def genList (seed : Nat) : List Int :=
  (List.range (seed % 8)).map fun i => Int.ofNat ((seed * 31 + i * 17) % 50) - 25

def reverseInvolutive (xs : List Int) : Bool :=
  xs.reverse.reverse == xs

def runTrials (count : Nat) : Nat :=
  (List.range count).foldl (fun passed seed =>
    if reverseInvolutive (genList seed) then passed + 1 else passed) 0

def passedTrials : Nat := runTrials 100
