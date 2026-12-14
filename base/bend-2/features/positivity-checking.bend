type TreeList:
  case Nil:
  case Cons:
    head: Tree
    tail: TreeList

# Strictly positive recursive occurrences are accepted by the checker.
type Tree:
  case Node:
    children: TreeList

# Negative self-occurrence rejected by strict positivity:
# type Bad:
#   case Wrap:
#     fn: Bad -> Bool

def leaf() -> Tree:
  Node{Nil{}}
