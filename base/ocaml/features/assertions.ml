let positive_ratio numerator denominator =
  assert (denominator > 0);
  numerator / denominator

let () =
  assert (positive_ratio 10 2 = 5);
  let failed =
    try
      ignore (positive_ratio 10 0);
      false
    with Assert_failure _ -> true
  in
  assert failed;
  Printf.printf "%d (zero asserted=%b)\n" (positive_ratio 10 2) failed
