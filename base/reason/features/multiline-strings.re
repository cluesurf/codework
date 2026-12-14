let address = {|Line 1
Line 2|};

let () = {
  let lines = String.split_on_char('\n', address);
  assert(List.length(lines) == 2);
  Printf.printf("%d lines\n%s\n", List.length(lines), address);
};
