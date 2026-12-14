def orderCode (ord : Ordering) : Int :=
  match ord with
  | .lt => -1
  | .eq => 0
  | .gt => 1

def cmpLess : Ordering := compare (3 : Int) 7
def cmpEqual : Ordering := compare (5 : Int) 5
def cmpGreater : Ordering := compare (9 : Int) 2

theorem threeWayResults :
    orderCode cmpLess = -1 ∧ orderCode cmpEqual = 0 ∧ orderCode cmpGreater = 1 :=
  ⟨rfl, rfl, rfl⟩
