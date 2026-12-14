let greeting = "Hello, \"world\"\n"

let () =
  assert (String.length greeting = 15);
  assert (greeting.[String.length greeting - 1] = '\n');
  print_string greeting
