def colors : Array String := #[
  "red",
  "green",
  "blue",
]

structure PairArgs where
  first : String
  second : String

def joinTwo (args : PairArgs) : String :=
  args.first ++ "-" ++ args.second

def colorCount : Nat := colors.size
def joined : String := joinTwo {
  first := "red",
  second := "blue",
}
