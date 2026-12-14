def fail (message : String) : IO Empty :=
  throw (IO.userError message)

def requirePositive (n : Int) : IO Int := do
  if n > 0 then
    return n
  else
    let impossible ← fail "expected positive integer"
    return Empty.elim impossible

def demo : IO Int :=
  requirePositive 8
