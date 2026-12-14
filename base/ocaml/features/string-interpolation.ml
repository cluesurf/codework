(* Uses ppx_string for compile-time string interpolation. *)
let format_status name unread_count =
  [%string "Hello, %{name} (%{unread_count#Int} unread)"]

let () =
  let message = format_status "Ada" 3 in
  assert (message = "Hello, Ada (3 unread)");
  print_endline message
