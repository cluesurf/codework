def base : Int := 10

def addBase (x : Int) : Int :=
  x + base

def callWithLocalShadow : Int :=
  let base : Int := 100
  addBase 5
