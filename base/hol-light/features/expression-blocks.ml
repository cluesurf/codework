(* A lexical begin/end block scopes width and height locally and yields 42. *)
let area =
  begin
    let width = 6 in
    let height = 7 in
    width * height
  end;;

(* Referencing width here would be an unbound-identifier compile error. *)
let () =
  assert (area = 42);
  Printf.printf "%d\n" area;;
