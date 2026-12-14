partial def halvings (n : Nat) : Nat := Id.run do
  let mut current := n
  let mut steps := 0
  while current > 1 do
    current := current / 2
    steps := steps + 1
  return steps

def fromSixteen : Nat := halvings 16
def fromOne : Nat := halvings 1
