type shape =
  | Circle of float
  | Rect of float * float

let area = function
  | Circle radius -> Float.pi *. radius *. radius
  | Rect (width, height) -> width *. height

let () =
  Printf.printf "%.0f\n" (area (Rect (3.0, 4.0)));
  Printf.printf "%.3f\n" (area (Circle 2.0))
