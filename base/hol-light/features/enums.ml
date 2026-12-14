(* Nullary variant constructors model finite enumerations cleanly. *)
type traffic_light =
  | Red
  | Yellow
  | Green;;

let next_light = function
  | Red -> Green
  | Green -> Yellow
  | Yellow -> Red;;

let () =
  assert (next_light Red = Green);
  assert (next_light Green = Yellow);
  assert (next_light Yellow = Red);;
