type node =
  | Node(string, list(int));

let () = {
  let first = Node("a", [1, 2]);
  let second = Node("a", [1, 2]);
  let third = Node("a", [1, 3]);
  assert(first == second);
  assert(first != third);
  Printf.printf("%b, %b\n", first == second, first == third);
};
