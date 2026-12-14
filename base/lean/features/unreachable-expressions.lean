def parityLabel (n : Int) : String :=
  match n.natAbs % 2 with
  | 0 => "even"
  | 1 => "odd"
  | _ => unreachable!

def evenLabel : String := parityLabel 4
def oddLabel : String := parityLabel 7
