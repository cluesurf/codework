#include "share/atspre_staload.hats"

datatype int_item = IntItem of (int)
datatype box (a: type) = Box (a) of (a)

// Universal boxed type parameters {a:type} are erased at compile time;
// every box(T) compiles to the exact same pointer-sized runtime container.
fun same_runtime_box (): bool = let
  val int_box: box (int_item) = Box (IntItem (1))
  val str_box: box (string) = Box ("a")
  val Box (IntItem (number)) = int_box
  val Box (text) = str_box
  val () = assertloc (number = 1 && text = "a")
in
  sizeof<box (int_item)> = sizeof<box (string)>
end

implement main0 () = let
  val same = same_runtime_box ()
  val () = assertloc (same = true)
in
  println! (same)
end
