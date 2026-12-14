def blockScopeDemo : Nat × Nat := Id.run do
  let total := 10
  let innerTotal := Id.run do
    let total := 25
    return total
  return (innerTotal, total)

theorem scopeResult : blockScopeDemo = (25, 10) :=
  rfl
