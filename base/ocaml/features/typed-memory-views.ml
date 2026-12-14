let sum_view (buffer : (float, Bigarray.float64_elt, Bigarray.c_layout) Bigarray.Array1.t) =
  let total = ref 0.0 in
  for index = 0 to Bigarray.Array1.dim buffer - 1 do
    total := !total +. buffer.{index}
  done;
  !total

let () =
  let buffer =
    Bigarray.Array1.of_array Bigarray.float64 Bigarray.c_layout [| 1.5; 2.5; 3.0; 4.0 |]
  in
  let total = sum_view buffer in
  assert (total = 11.0);
  Printf.printf "%.1f\n" total
