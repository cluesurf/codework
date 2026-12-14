def makeAdder (step : Int) : Int -> Int :=
  fun x => x + step

def addFive : Int -> Int := makeAdder 5

#eval addFive 7
