let greet ?(punctuation = "!") name =
  Printf.sprintf "Hello, %s%s" name punctuation

let () =
  assert (greet "Ada" = "Hello, Ada!");
  assert (greet ~punctuation:"?" "Ada" = "Hello, Ada?");
  print_endline (greet "Ada");
  print_endline (greet ~punctuation:"?" "Ada")
