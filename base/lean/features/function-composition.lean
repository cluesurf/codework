def increment (x : Int) : Int := x + 1
def square (x : Int) : Int := x * x

def incrementThenSquare : Int → Int :=
  square ∘ increment

def result : Int :=
  incrementThenSquare 4
