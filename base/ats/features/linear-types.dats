#include "share/atspre_staload.hats"

// Linear viewtype ('datavtype') must be consumed exactly once.
datavtype file_handle = FileHandle of (int)

fun open_handle (descriptor: int): file_handle =
  FileHandle (descriptor)

fun close_handle (handle: file_handle): int = let
  val ~FileHandle (descriptor) = handle
in
  descriptor
end

fun with_handle (handle: file_handle): int =
  close_handle (handle)

implement main0 () = let
  val closed_fd = with_handle (open_handle (3))
  // Omitting close_handle or closing twice fails static linear type checking.
  val () = assertloc (closed_fd = 3)
in
  println! ("closed fd ", closed_fd)
end
