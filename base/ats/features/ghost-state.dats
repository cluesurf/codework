#include "share/atspre_staload.hats"

// Ghost proof family mirrors pushed history at compile time and erases completely at runtime.
dataprop STACK_HIST (count: int, top: int) =
  | HistEmpty (0, 0) of ()
  | {n:nat}{prev,value:int} HistPush (n + 1, value) of (STACK_HIST (n, prev))

datatype bounded_stack (n: int, top: int) =
  | Stack (n, top) of (STACK_HIST (n, top) | int n, int top)

fun push_item {n:nat | n < 8}{prev,value:int}
  (stack: bounded_stack (n, prev), value: int value): bounded_stack (n + 1, value) = let
  val Stack (pf_hist | count, _) = stack
in
  Stack (HistPush (pf_hist) | count + 1, value)
end

implement main0 () = let
  val empty = Stack (HistEmpty () | 0, 0)
  val after_push = push_item (empty, 10)
  val Stack (pf_hist | count, top_value) = after_push
  // Ghost proof 'pf_hist' verifies top == 10 statically and cannot be returned as runtime data.
  val () = assertloc (count = 1 && top_value = 10)
in
  println! ("count=", count, ", top=", top_value)
end
