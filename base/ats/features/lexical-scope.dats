#include "share/atspre_staload.hats"

val base: int = 10

fun add_base (value: int): int = value + base

fun call_with_shadowed_base (): int = let
  val base: int = 100
in
  add_base (5)
end

implement main0 () = let
  val result = call_with_shadowed_base ()
  val () = assertloc (result = 15)
in
  println! (result)
end
