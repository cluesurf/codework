let rec last_of fallback = function
  | [] -> fallback
  | [ last ] -> last
  | _ :: tail -> last_of fallback tail

let ends_sum = function
  | [] -> 0
  | [ only ] -> only
  | first :: rest -> first + last_of first rest

let () =
  assert (ends_sum [ 10; 20; 30; 5 ] = 15);
  assert (ends_sum [ 9 ] = 9);
  assert (ends_sum [] = 0);
  Printf.printf "%d, %d, %d\n"
    (ends_sum [ 10; 20; 30; 5 ]) (ends_sum [ 9 ]) (ends_sum [])
