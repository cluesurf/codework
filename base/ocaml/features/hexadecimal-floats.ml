let exact_half_plus = 0x1.8p-1
let sixteen = 0x1.0p4

let () =
  assert (exact_half_plus = 0.75);
  assert (sixteen = 16.0);
  Printf.printf "%.2f, %.1f\n" exact_half_plus sixteen
