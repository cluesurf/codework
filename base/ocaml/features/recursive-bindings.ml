let compute_factorial input =
  let rec factorial n =
    if n <= 1 then 1 else n * factorial (n - 1)
  in
  factorial input

let () =
  Printf.printf "%d\n" (compute_factorial 5);
  Printf.printf "%d\n" (compute_factorial 0)
