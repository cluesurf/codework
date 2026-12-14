inductive Node where
  | mk (label : String) (values : List Nat)
  deriving BEq

def leftNode : Node := Node.mk "a" [1, 2]
def rightNode : Node := Node.mk "a" [1, 2]
def otherNode : Node := Node.mk "a" [1, 3]

def equalCheck : Bool := leftNode == rightNode
def unequalCheck : Bool := leftNode == otherNode
