mp def immutabilityDemo : UInt64 × UInt64 := do
  let base : UInt64 := 10
  let next := base +% 5
  let mut counter : UInt64 := 0
  counter := counter +% 1
  counter := counter +% 1
  return (next, counter)

#eval immutabilityDemo -- (15, 2)
