(* Constant integer literals match directly in pattern arms in order. *)
let http_label = function
  | 200 -> "ok"
  | 404 -> "not_found"
  | 500 -> "server_error"
  | _ -> "other";;

let () =
  assert (http_label 200 = "ok");
  assert (http_label 404 = "not_found");
  assert (http_label 418 = "other");
  Printf.printf "%s, %s, %s\n" (http_label 200) (http_label 404) (http_label 418);;
