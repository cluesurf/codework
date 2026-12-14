type node = Node of string * int list

let () =
  let first = Node ("a", [1; 2]) in
  let second = Node ("a", [1; 2]) in
  let third = Node ("a", [1; 3]) in
  Printf.printf "%b\n" (first = second);
  Printf.printf "%b\n" (first = third)
