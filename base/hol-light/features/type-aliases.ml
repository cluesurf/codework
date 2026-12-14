(* A transparent type alias is completely interchangeable with its target tuple. *)
type point_2d = float * float;;

let manhattan ((x, y) : point_2d) =
  Float.abs x +. Float.abs y;;

let () =
  let plain_tuple = (3.0, 4.0) in
  assert (manhattan plain_tuple = 7.0);
  Printf.printf "%.1f\n" (manhattan plain_tuple);;
