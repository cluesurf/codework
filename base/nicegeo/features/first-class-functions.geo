def addOne (x : Int) : Int := x + 1
def square (x : Int) : Int := x * x

def pipeline : List (Int -> Int) := [addOne, square]

def applyAll (fns : List (Int -> Int)) (x : Int) : Int :=
  match fns with
  | [] => x
  | f :: rest => applyAll rest (f x)
  end

#eval applyAll pipeline 3
