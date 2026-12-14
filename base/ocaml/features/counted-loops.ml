let sum_squares first last =
  let total = ref 0 in
  for i = first to last do
    total := !total + (i * i)
  done;
  !total

let () =
  assert (sum_squares 1 5 = 55);
  assert (sum_squares 1 3 = 14);
  Printf.printf "%d, %d\n" (sum_squares 1 5) (sum_squares 1 3)
