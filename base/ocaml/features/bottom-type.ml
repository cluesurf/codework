(* Raising has universally quantified return type ['a], unifying with any target type. *)
let fail (message : string) : 'a = failwith message

let require_positive (n : int) : int =
  if n > 0 then n else fail "expected positive integer"

let () =
  assert (require_positive 8 = 8);
  let diverged =
    try
      ignore (require_positive (-1));
      false
    with Failure _ -> true
  in
  assert diverged;
  Printf.printf "%d\n" (require_positive 8)
