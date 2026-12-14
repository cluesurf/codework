let inspect_primes () =
  let primes = [| 2; 3; 5; 7; 11 |] in
  (Array.length primes, primes.(0), primes.(Array.length primes - 1))

let () =
  let count, first, last = inspect_primes () in
  assert (count = 5 && first = 2 && last = 11);
  Printf.printf "(%d, %d, %d)\n" count first last
