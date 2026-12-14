#include "share/atspre_staload.hats"

datatype item = Item of (int)

datatype nest (a: type) =
  | Leaf (a) of (a)
  | Branch (a) of (nest ('(a, a)))

fun depth {a:type} (tree: nest (a)): int =
  case+ tree of
  | Leaf (_) => 0
  | Branch (inner) => 1 + depth {'(a, a)} (inner)

implement main0 () = let
  val shallow: nest (item) = Leaf (Item (1))
  val deep: nest (item) =
    Branch (
      Branch (
        Leaf ('('(Item (1), Item (2)), '(Item (3), Item (4))))
      )
    )
  val () = assertloc (depth (shallow) = 0)
  val () = assertloc (depth (deep) = 2)
in
  println! (depth (shallow), ", ", depth (deep))
end
