(* Local let generalizes id to 'a -> 'a so one binding instantiates at int and string. *)
let pair_identity () =
  let id x = x in
  (id 42, id "ok");;

let () =
  let number, status = pair_identity () in
  assert (number = 42 && status = "ok");
  Printf.printf "(%d, %s)\n" number status;;
