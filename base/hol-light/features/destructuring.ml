(* Pattern bindings unpack records and tuples directly by shape. *)
type point = { x : int; y : int };;

let origin = { x = 3; y = 4 };;
let { x; y } = origin;;
let name, score = ("Ada", 42);;

let () =
  assert (x = 3 && y = 4);
  assert (name = "Ada" && score = 42);
  Printf.printf "(%d, %d) %s=%d\n" x y name score;;
