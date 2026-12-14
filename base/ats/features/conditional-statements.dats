#include "share/atspre_staload.hats"

fun record_sign (number: int, log: ref (List0 (string))): void =
  if number > 0 then
    !log := list_cons ("pos", !log)
  else if number = 0 then
    !log := list_cons ("zero", !log)
  else
    !log := list_cons ("neg", !log)

implement main0 () = let
  val log = ref<List0 (string)> (list_nil ())
  val () = record_sign (4, log)
  val () = record_sign (0, log)
  val () = record_sign (~9, log)
  val () = assertloc (list_length (!log) = 3)
in
  println! ("recorded ", list_length (!log), " entries")
end
