(* Plain let bindings cannot be reassigned; port := 9090 fails typechecking. *)
let port = 8080;;
let next_port = port + 1;;

(* Attempting `port := 9090` is a compile-time type error because port : int. *)
let () =
  assert (port = 8080);
  assert (next_port = 8081);
  Printf.printf "%d -> %d\n" port next_port;;
