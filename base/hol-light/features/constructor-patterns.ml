(* Constructor patterns dispatch on the active variant and unpack its payload. *)
type shape =
  | Circle of float
  | Rect of float * float;;

let area = function
  | Circle radius -> Float.pi *. radius *. radius
  | Rect (width, height) -> width *. height;;

let () =
  assert (area (Rect (3.0, 4.0)) = 12.0);
  assert (Float.abs (area (Circle 2.0) -. 12.56637) < 1e-3);
  Printf.printf "%.1f, %.3f\n" (area (Rect (3.0, 4.0))) (area (Circle 2.0));;
