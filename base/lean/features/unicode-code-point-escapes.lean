-- BMP escapes use `\uXXXX`; supplementary plane scalar values use `Char.ofNat`.
def badge : String :=
  s!"\u03BB {Char.ofNat 0x1F680}"

def scalarValues : List Nat :=
  badge.toList.map Char.toNat

theorem badgeScalars : scalarValues = [0x03BB, 0x0020, 0x1F680] :=
  rfl
