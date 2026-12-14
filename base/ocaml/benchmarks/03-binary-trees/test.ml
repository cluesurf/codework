let parse_int_default s default =
  try int_of_string s with Failure _ -> default

let () =
  let min_depth = 4 in
  let requested =
    if Array.length Sys.argv > 1 then
      parse_int_default Sys.argv.(1) 14
    else
      14
  in
  let effective_max = max (min_depth + 2) requested in
  let stretch_depth = effective_max + 1 in
  let stretch_check = Code.check_tree (Code.make_tree stretch_depth) in
  Printf.printf "stretch tree of depth %d\t check: %d\n" stretch_depth stretch_check;

  let long_lived = Code.make_tree effective_max in

  let depth = ref min_depth in
  while !depth <= effective_max do
    let d = !depth in
    let iterations = 1 lsl (effective_max - d + min_depth) in
    let total = Code.sum_trees d iterations in
    Printf.printf "%d\t trees of depth %d\t check: %d\n" iterations d total;
    depth := d + 2
  done;

  Printf.printf "long lived tree of depth %d\t check: %d\n" effective_max (Code.check_tree long_lived)
