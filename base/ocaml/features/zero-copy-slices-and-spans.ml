let sum_slice slice =
  let total = ref 0 in
  for index = 0 to Bigarray.Array1.dim slice - 1 do
    total := !total + slice.{index}
  done;
  !total

let () =
  let data = Bigarray.Array1.of_array Bigarray.int Bigarray.c_layout [| 10; 20; 30; 40; 50 |] in
  let middle = Bigarray.Array1.sub data 1 3 in
  assert (sum_slice middle = 90);
  (* Mutating through the zero-copy view updates the backing array in place. *)
  middle.{0} <- 99;
  assert (data.{1} = 99);
  middle.{0} <- 20;
  Printf.printf "%d\n" (sum_slice middle)
