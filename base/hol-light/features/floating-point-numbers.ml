(* Library: OCaml's Stdlib.Float provides IEEE-754 double-precision arithmetic. *)
let circle_area radius =
  Float.pi *. radius *. radius;;

let () =
  let area = circle_area 2.5 in
  let pos_inf = 1.0 /. 0.0 in
  let not_a_num = 0.0 /. 0.0 in
  assert (Float.abs (area -. 19.634954084936208) < 1e-12);
  assert (pos_inf = Float.infinity);
  assert (Float.is_nan not_a_num);
  assert (not_a_num <> not_a_num);
  Printf.printf "%.15f\n" area;;
