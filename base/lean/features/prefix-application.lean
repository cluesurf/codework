def add (a b : Int) : Int := a + b
def mul (a b : Int) : Int := a * b

def computeScaled (a b c : Int) : Int :=
  mul (add a b) c

def firstResult : Int := computeScaled 3 4 5
def secondResult : Int := computeScaled 2 6 3
