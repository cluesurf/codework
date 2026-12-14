def applyToTen (f : Int -> Int) : Int :=
  f 10

-- Parameter type of `x` flows inward; return type `Int` synthesizes outward
def result := applyToTen (fun x => x + 1)
