let parse_int_default s default =
  try int_of_string s with Failure _ -> default

let () =
  let limit =
    if Array.length Sys.argv > 1 then
      max 0 (parse_int_default Sys.argv.(1) 1000000)
    else
      1000000
  in
  let count, last_prime, sum = Code.sieve limit in
  Printf.printf "%d %d %Ld\n" count last_prime sum
