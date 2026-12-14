(* Uses the Zarith library (Z) for arbitrary-precision integers without overflow. *)
let rec factorial n =
  if n <= 1 then Z.one else Z.mul (Z.of_int n) (factorial (n - 1))

let () =
  let power = Z.pow (Z.of_int 2) 100 in
  let fact30 = factorial 30 in
  assert (Z.to_string power = "1267650600228229401496703205376");
  assert (Z.to_string fact30 = "265252859812191058636308480000000");
  Printf.printf "%s\n%s\n" (Z.to_string power) (Z.to_string fact30)
