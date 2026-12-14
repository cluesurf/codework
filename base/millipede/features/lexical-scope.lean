def base : Int := 10

def addBase (x : Int) : Int :=
  x + base

def caller : Int :=
  let base := 100
  addBase 5

#eval caller -- 15
