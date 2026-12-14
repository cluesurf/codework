def sumPair (pair : Int × Int) : Int :=
  let (x, y) := pair
  x + y

def unwrapOrZero (opt : Option Int) : Int := Id.run do
  -- `let some v := opt` without an `| else` branch is rejected as a refutable pattern.
  let some v := opt | return 0
  return v

def pairTotal : Int := sumPair (2, 5)
def presentValue : Int := unwrapOrZero (some 9)
