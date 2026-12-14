def oneMillion : Nat := 1_000_000

def matchesPlain : Bool :=
  oneMillion == 1000000

theorem sameValue : oneMillion = 1000000 :=
  rfl
