(* Uses Jane Street's ppx_string library for compile-time string interpolation. *)
open Base

let format_status name unread_count =
  [%string "Hello, %{name} (%{unread_count#Int} unread)"]

let () =
  let message = format_status "Ada" 3 in
  assert (String.equal message "Hello, Ada (3 unread)");
  Stdlib.print_endline message
