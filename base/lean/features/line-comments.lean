-- Doubles the input integer by multiplying it by 2.
def doubleValue (n : Int) : Int :=
  2 * n -- multiply the parameter by two

def positiveResult : Int := doubleValue 6
def negativeResult : Int := doubleValue (-3)
