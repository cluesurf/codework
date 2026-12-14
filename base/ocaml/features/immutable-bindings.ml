let port = 8080
let next_port = port + 1

(* Bindings are immutable in OCaml:
   [port := 9090] is a compile-time type error because [port] has type [int],
   not [int ref], and [port = 9090] is a boolean equality comparison. *)
let () =
  assert (port = 8080);
  assert (next_port = 8081);
  Printf.printf "%d\n" next_port
