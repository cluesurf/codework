#include "share/atspre_staload.hats"

implement main0 () = let
  val port = 8080
  val next_port = port + 1
  // Reassigning an immutable val binding fails at compile time:
  // val () = port := 9090
  val () = assertloc (next_port = 8081)
in
  println! (port, " -> ", next_port)
end
