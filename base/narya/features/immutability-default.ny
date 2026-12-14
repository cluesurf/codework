def base : Nat := 10
def next : Nat := add base 5

-- Pure functional state transition replaces in-place mutation
def step (counter : Nat) : Nat := add counter 1
def finalCounter : Nat := step (step 0)
