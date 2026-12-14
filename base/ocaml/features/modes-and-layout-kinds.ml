(* OxCaml locality modes keep stack buffers from escaping their call frame *)
let sum_local (values : float array @ local) : float =
  let total = ref 0.0 in
  for index = 0 to Array.length values - 1 do
    total := !total +. values.(index)
  done;
  !total

let () =
  let result = sum_local (local_ [| 1.5; 2.5; 3.0 |]) in
  Printf.printf "%.1f\n" result
