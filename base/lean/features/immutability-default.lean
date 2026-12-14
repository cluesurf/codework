def demo : Nat × Nat × Nat := Id.run do
  let base := 10
  let next := base + 5
  let mut count := 0
  count := count + 1
  count := count + 1
  return (base, next, count)
