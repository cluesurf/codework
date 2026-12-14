(* Local named function square lives inside hypotenuse and is hidden outside. *)
let hypotenuse width height =
  let square value = value *. value in
  sqrt (square width +. square height);;

let () =
  assert (hypotenuse 3.0 4.0 = 5.0);
  assert (hypotenuse 5.0 12.0 = 13.0);
  Printf.printf "%.1f, %.1f\n" (hypotenuse 3.0 4.0) (hypotenuse 5.0 12.0);;
