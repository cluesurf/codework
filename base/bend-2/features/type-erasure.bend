type Box(-A: Type):
  case MkBox:
    value: A

# Leading `-` marks `A` as compile-time erased, leaving one uniform runtime `MkBox` node.
def unbox(-A: Type, box: Box(A)) -> A:
  match box:
    case MkBox{value}:
      value

def same_runtime_box() -> Bool:
  int_box = MkBox{1}
  str_box = MkBox{"a"}
  (unbox(U64, int_box) == 1) & (unbox(String, str_box) == "a")

def main() -> Bool:
  same_runtime_box()
