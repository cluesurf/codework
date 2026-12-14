let () =
  let right_assoc = 2.0 ** 3.0 ** 2.0 in
  let three_to_four = 3.0 ** 4.0 in
  (* Unary [ -2.0 ] is part of the float literal, whereas [ -. ] applies after [ ** ]. *)
  let negated_power = -. (2.0 ** 2.0) in
  assert (right_assoc = 512.0);
  assert (three_to_four = 81.0);
  assert (negated_power = -4.0);
  Printf.printf "%.0f, %.0f, %.0f\n" right_assoc three_to_four negated_power
