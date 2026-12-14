type shape =
  | Circle of float
  | Rectangle of float * float

let area = function
  | Circle radius -> Float.pi *. radius *. radius
  | Rectangle (width, height) -> width *. height

let () =
  Printf.printf "%.5f\n%.1f\n" (area (Circle 2.0)) (area (Rectangle (3.0, 4.0)))
