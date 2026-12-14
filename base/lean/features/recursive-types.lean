inductive IntList where
  | empty
  | cons (head : Int) (tail : IntList)

def sumList : IntList → Int
  | .empty => 0
  | .cons head tail => head + sumList tail

def sample : IntList :=
  .cons 1 (.cons 2 (.cons 3 .empty))

def total : Int := sumList sample
def emptyTotal : Int := sumList .empty
