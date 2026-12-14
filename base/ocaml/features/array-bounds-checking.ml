let read_at numbers index = numbers.(index)

let () =
  let numbers = [| 10; 20; 30 |] in
  assert (read_at numbers 2 = 30);
  let trapped =
    try
      ignore (read_at numbers 5);
      false
    with Invalid_argument _ -> true
  in
  assert trapped;
  Printf.printf "%d (out_of_bounds_caught=%b)\n" (read_at numbers 2) trapped
