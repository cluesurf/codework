def comparePair (pair : Int × Int) : String :=
  match pair, pair.1 == pair.2, decide (pair.1 > pair.2) with
  | (_, _), true, _ => "equal"
  | (_, _), false, true => "greater"
  | (_, _), false, false => "less"

def eqLabel : String := comparePair (3, 3)
def gtLabel : String := comparePair (5, 2)
def ltLabel : String := comparePair (1, 4)
