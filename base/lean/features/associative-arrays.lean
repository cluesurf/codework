import Std.Data.HashMap

def lookupUpdatedScores : Option Nat × Option Nat :=
  let scores : Std.HashMap String Nat :=
    ({} : Std.HashMap String Nat)
      |>.insert "ada" 95
      |>.insert "lin" 88
      |>.insert "sam" 91
      |>.insert "lin" 92
  (scores["lin"]?, scores["ada"]?)
