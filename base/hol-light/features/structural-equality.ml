(* Built-in = compares constructors and nested lists structurally by value. *)
type node = Node of string * int list;;

let () =
  let first = Node ("a", [1; 2]) in
  let second = Node ("a", [1; 2]) in
  let different = Node ("a", [1; 3]) in
  assert (first == first);
  assert (first != second);
  assert (first = second);
  assert (not (first = different));
  Printf.printf "%b, %b\n" (first = second) (first = different);;
