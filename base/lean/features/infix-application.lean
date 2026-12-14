def divides (a b : Int) : Bool :=
  a != 0 && b % a == 0

infix:50 " divides " => divides

def dividesTwelve : Bool := 3 divides 12
def failsTwelve : Bool := 5 divides 12
