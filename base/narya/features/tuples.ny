def Pair (A B : Type) : Type := sig (
  fst : A,
  snd : B
)

def pioneer : Pair String Nat := ( fst := "Ada", snd := 1843 )
def name : String := pioneer .fst
def year : Nat := pioneer .snd
