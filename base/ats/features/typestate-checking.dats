#include "share/atspre_staload.hats"

datavtype socket (open: bool) =
  | OpenSock (true) of (int)
  | ClosedSock (false) of (int)

fun open_socket (): socket (true) = OpenSock (1)

fun read_socket (handle: !socket (true)): string = "data"

fun close_socket (handle: socket (true)): socket (false) = let
  val ~OpenSock (fd) = handle
in
  ClosedSock (fd)
end

fun drop_closed (handle: socket (false)): void = let
  val ~ClosedSock (_) = handle
in
  ()
end

implement main0 () = let
  val opened = open_socket ()
  val payload = read_socket (opened)
  val closed = close_socket (opened)
  // Calling read_socket (closed) fails at compile time (false != true).
  val () = drop_closed (closed)
  val () = assertloc (payload = "data")
in
  println! (payload)
end
