def readAt (nums : Array Nat) (index : Nat) : Option Nat :=
  nums[index]?

def nums : Array Nat := #[10, 20, 30]
def validRead : Option Nat := readAt nums 2
def outOfBoundsRead : Option Nat := readAt nums 5

-- Static bounds-checked indexing requires a proof that `index < nums.size`:
def provenRead : Nat := nums[2]'(by decide)
