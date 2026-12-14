(* Double-quoted strings interpret escape sequences for quotes and newlines. *)
let greeting = "Hello, \"world\"\n";;

let () =
  assert (String.length greeting = 15);
  assert (greeting.[7] = '"');
  assert (greeting.[14] = '\n');
  print_string greeting;;
