let ( let* ) = Option.bind

let add_parsed left right =
  let* x = int_of_string_opt left in
  let* y = int_of_string_opt right in
  Some (x + y)

let () =
  assert (add_parsed "12" "30" = Some 42);
  assert (add_parsed "12" "bad" = None);
  match add_parsed "12" "30" with
  | Some total -> Printf.printf "%d\n" total
  | None -> print_endline "none"
