let rec sum_to n accumulator =
  if n <= 0 then accumulator
  else sum_to (n - 1) (accumulator + n)

let () =
  let total = sum_to 100_000 0 in
  assert (total = 5_000_050_000);
  Printf.printf "%d\n" total
