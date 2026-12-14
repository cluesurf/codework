(* OxCaml layout kinds abstract over boxed values and unboxed register layouts *)
let pick_first_boxed (type (a : value)) (first : a) (_second : a) : a = first

let pick_first_unboxed (type (a : bits64)) (first : a) (_second : a) : a = first

let () =
  print_endline (pick_first_boxed "left" "right");
  let chosen = pick_first_unboxed #10L #20L in
  Printf.printf "%Ld\n" (Int64_u.to_int64 chosen)
