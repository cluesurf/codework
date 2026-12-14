(* Function composition combines increment and square into a single pipeline. *)
let compose f g x = f (g x);;
let increment x = x + 1;;
let square x = x * x;;

let square_after_increment = compose square increment;;

let () =
  assert (square_after_increment 4 = 25);
  Printf.printf "%d\n" (square_after_increment 4);;
