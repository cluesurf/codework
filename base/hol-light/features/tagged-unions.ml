(* Inline-record variant constructors attach named payloads to each union tag. *)
type shape =
  | Circle of { radius : float }
  | Rect of { width : float; height : float };;

let area = function
  | Circle { radius } -> Float.pi *. radius *. radius
  | Rect { width; height } -> width *. height;;

let () =
  let c = area (Circle { radius = 2.0 }) in
  let r = area (Rect { width = 3.0; height = 4.0 }) in
  assert (Float.abs (c -. 12.56637) < 1e-4);
  assert (r = 12.0);
  Printf.printf "%.5f, %.1f\n" c r;;
