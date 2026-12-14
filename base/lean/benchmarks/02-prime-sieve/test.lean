def sieve (limit : Nat) : Nat × Nat × Nat := Id.run do
  if limit < 2 then
    return (0, 0, 0)
  let mut isPrime := Array.replicate (limit + 1) true
  isPrime := isPrime.set! 0 false
  isPrime := isPrime.set! 1 false
  let mut p := 2
  while p * p <= limit do
    if isPrime[p]! then
      let mut m := p * p
      while m <= limit do
        isPrime := isPrime.set! m false
        m := m + p
    p := p + 1
  let mut count : Nat := 0
  let mut lastPrime : Nat := 0
  let mut sum : Nat := 0
  for i in [2 : limit + 1] do
    if isPrime[i]! then
      count := count + 1
      lastPrime := i
      sum := sum + i
  return (count, lastPrime, sum)

def main (args : List String) : IO Unit := do
  let limit := match args.head? with
    | some s => s.toNat?.getD 1000000
    | none => 1000000
  let (count, lastPrime, sum) := sieve limit
  IO.println s!"{count} {lastPrime} {sum}"
