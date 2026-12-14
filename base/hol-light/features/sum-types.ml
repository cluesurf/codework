(* Algebraic sum type Shape carries variant-specific geometric payloads. *)
type shape =
  | Circle of float
  | Rectangle of float * float;;

let area = function
  | Circle radius -> Float.pi *. radius *. radius
  | Rectangle (width, height) -> width *. height;;

let () =
  let circle_area = area (Circle 2.0) in
  let rect_area = area (Rectangle (3.0, 4.0)) in
  assert (Float.abs (circle_area -. 12.56637) < 1e-4);
  assert (rect_area = 12.0);
  Printf.printf "%.5f, %.1f\n" circle_area rect_area;;
