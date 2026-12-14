(* let rec brings factorial into scope inside its own definition body. *)
let compute_factorial n =
  let rec factorial k =
    if k <= 1 then 1 else k * factorial (k - 1)
  in
  factorial n;;

let () =
  assert (compute_factorial 5 = 120);
  assert (compute_factorial 0 = 1);
  Printf.printf "%d, %d\n" (compute_factorial 5) (compute_factorial 0);;
