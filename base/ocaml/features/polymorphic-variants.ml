let code_for = function
  | `Red -> 1
  | `Blue -> 2

let wide_handler = function
  | `Red -> "warm"
  | `Blue | `Green -> "cool"

let () =
  let color : [ `Red | `Blue ] = `Blue in
  Printf.printf "%d\n" (code_for `Red);
  print_endline (wide_handler (color :> [ `Red | `Blue | `Green ]))
