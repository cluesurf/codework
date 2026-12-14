def sumMutably (items : List Int) : Int :=
  runST fun σ => do
    let acc ← ST.mkRef (σ := σ) (0 : Int)
    for item in items do
      acc.modify (· + item)
    acc.get

-- Returning `acc : ST.Ref σ Int` from `runST` fails because `σ` cannot escape the rank-2 quantifier.
def result : Int :=
  sumMutably [2, 4, 6]
