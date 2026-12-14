macro "wrap_list " "[" middle:term,* "]" : term => do
  let items := #[← `(1)] ++ middle.getElems ++ #[← `(5)]
  `([ $items,* ])

def flatList : List Nat := wrap_list [2, 3, 4]
def edgesOnly : List Nat := wrap_list []

theorem spliceChecks : flatList = [1, 2, 3, 4, 5] ∧ edgesOnly = [1, 5] :=
  ⟨rfl, rfl⟩
