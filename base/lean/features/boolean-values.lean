def isReady : Bool := true
def hasError : Bool := false

def canProceed : Bool := isReady && !hasError
def shouldAbort : Bool := !isReady || hasError
def comparisonOr : Bool := false || (3 > 5)

-- Integers such as `1` are rejected wherever `Bool` is expected.
theorem boolResults :
    canProceed = true ∧ shouldAbort = false ∧ comparisonOr = false :=
  ⟨rfl, rfl, rfl⟩
