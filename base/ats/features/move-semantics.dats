#include "share/atspre_staload.hats"

fun consume (text: Strptr1): size_t = let
  val length = strptr_length (text)
  val () = strptr_free (text)
in
  length
end

implement main0 () = let
  val owned_text = string0_copy ("hello")
  val length = consume (owned_text)
  // Post-move access to 'owned_text' is rejected statically by linear type checking.
  val () = assertloc (length = i2sz 5)
in
  println! (length)
end
