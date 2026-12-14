let () =
  let less = Int.compare 3 7 in
  let equal = Int.compare 5 5 in
  let greater = Int.compare 9 2 in
  assert (less < 0);
  assert (equal = 0);
  assert (greater > 0);
  Printf.printf "%d, %d, %d\n" less equal greater
