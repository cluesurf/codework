def addOne (x : Int) : Int := x + 1
def square (x : Int) : Int := x * x

def applyAll (operations : List (Int → Int)) (initial : Int) : Int :=
  operations.foldl (fun acc fn => fn acc) initial

def result : Int :=
  applyAll [addOne, square] 3
