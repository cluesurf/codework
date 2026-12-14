def parity (n : Int) : String :=
  let label :=
    if n % 2 == 0 then "even"
    else "odd"
  label

def fourParity : String := parity 4
def sevenParity : String := parity 7
