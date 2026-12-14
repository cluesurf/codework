(* OCaml models mutable local variables explicitly with reference cells. *)
let final_score () =
  let score = ref 10 in
  score := !score + 15;
  score := 40;
  !score

let () =
  let result = final_score () in
  assert (result = 40);
  Printf.printf "%d\n" result
