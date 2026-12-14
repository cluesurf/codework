#include "share/atspre_staload.hats"

datavtype file_handle = FileHandle of (int)

fun close_handle (handle: file_handle): int = let
  val ~FileHandle (descriptor) = handle
in
  descriptor
end

implement main0 () = let
  val handle1 = FileHandle (7)
  val handle2 = handle1
  val closed_fd = close_handle (handle2)
  // Passing moved-from 'handle1' again fails compilation:
  // val bad = close_handle (handle1)
  val () = assertloc (closed_fd = 7)
in
  println! ("closed ", closed_fd)
end
