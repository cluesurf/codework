let first = "Ada"
let last = "Lovelace"
let full_name = first ^ " " ^ last

let () =
  assert (full_name = "Ada Lovelace");
  assert ("v" ^ "2" = "v2");
  print_endline full_name
