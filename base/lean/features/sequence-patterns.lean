def endsSum : List Int → Int
  | [] => 0
  | [only] => only
  | first :: rest => first + rest.getLastD 0

def manySum : Int := endsSum [10, 20, 30, 5]
def singleSum : Int := endsSum [9]
def emptySum : Int := endsSum []

theorem sequenceSums : manySum = 15 ∧ singleSum = 9 ∧ emptySum = 0 :=
  ⟨rfl, rfl, rfl⟩
