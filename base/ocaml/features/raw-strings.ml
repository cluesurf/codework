let raw_path = {|C:\users\ada\notes.txt|}

let () =
  assert (raw_path = "C:\\users\\ada\\notes.txt");
  print_endline raw_path
