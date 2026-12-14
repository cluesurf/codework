inductive LedgerOp where
  | add (n : Int)
  | subtract (n : Int)

def runLedger (ops : List LedgerOp) : Int :=
  ops.foldl (fun bal op =>
    match op with
    | .add n => bal + n
    | .subtract n => bal - n) 0

#eval runLedger [.add 10, .subtract 3, .add 5] -- 12
