let odd_square_sum numbers =
  numbers
  |> List.to_seq
  |> Seq.filter (fun n -> n mod 2 <> 0)
  |> Seq.map (fun n -> n * n)
  |> Seq.fold_left ( + ) 0

let () =
  let total = odd_square_sum [ 1; 2; 3; 4; 5 ] in
  assert (total = 35);
  Printf.printf "%d\n" total
