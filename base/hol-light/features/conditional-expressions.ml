(* Inline if/else if/else evaluates directly into an immutable binding tier. *)
let classify temp =
  let tier =
    if temp >= 30 then "hot"
    else if temp >= 15 then "mild"
    else "cold"
  in
  tier;;

let () =
  assert (classify 32 = "hot");
  assert (classify 20 = "mild");
  assert (classify 5 = "cold");
  Printf.printf "%s, %s, %s\n" (classify 32) (classify 20) (classify 5);;
