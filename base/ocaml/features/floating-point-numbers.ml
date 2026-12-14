let circle_area radius = Float.pi *. radius *. radius

let () =
  let area = circle_area 2.5 in
  let pos_inf = 1.0 /. 0.0 in
  let not_a_number = 0.0 /. 0.0 in
  assert (Float.abs (area -. 19.634954084936208) < 1e-12);
  assert (Float.is_infinite pos_inf);
  assert (Float.is_nan not_a_number && not_a_number <> not_a_number);
  Printf.printf "%.15f\n" area
