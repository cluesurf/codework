[@@@warning "@51"]

(* Annotating a non-tail call such as [n * (bad_factorial [@tailcall]) (n - 1)]
   fails compilation under Warning 51. *)
let rec factorial_tail n accumulator =
  if n <= 1 then accumulator
  else (factorial_tail [@tailcall]) (n - 1) (n * accumulator)

let () =
  let result = factorial_tail 5 1 in
  assert (result = 120);
  Printf.printf "%d\n" result
