type IntList:
  case Nil:
  case Cons:
    head: U64
    tail: IntList

type Node:
  case MkNode:
    label: String
    items: IntList

def list_eq(xs: IntList, ys: IntList) -> Bool:
  match xs ys:
    case Nil{} Nil{}:
      True{}
    case Cons{x, xt} Cons{y, yt}:
      if x == y: list_eq(xt, yt) else: False{}
    case _ _:
      False{}

def node_eq(a: Node, b: Node) -> Bool:
  match a b:
    case MkNode{la, xa} MkNode{lb, xb}:
      if la == lb: list_eq(xa, xb) else: False{}

def main() -> Bool & Bool:
  left = MkNode{"a", Cons{1, Cons{2, Nil{}}}}
  same = MkNode{"a", Cons{1, Cons{2, Nil{}}}}
  diff = MkNode{"a", Cons{1, Cons{3, Nil{}}}}
  (node_eq(left, same), node_eq(left, diff))
