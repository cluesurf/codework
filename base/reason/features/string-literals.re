let greeting = "Hello, \"world\"\n";

let () = {
  let count = String.length(greeting);
  assert(count == 15);
  assert(String.get(greeting, count - 1) == '\n');
  Printf.printf("length=%d\n%s", count, greeting);
};
