type tree =
  | Leaf
  | Node of tree * tree

let rec make_tree depth =
  if depth <= 0 then Leaf
  else Node (make_tree (depth - 1), make_tree (depth - 1))

let rec check_tree = function
  | Leaf -> 1
  | Node (l, r) -> 1 + check_tree l + check_tree r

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
  let stretch_check = check_tree (make_tree stretch_depth) in
  Printf.printf "stretch tree of depth %d\t check: %d\n" stretch_depth stretch_check;

  let long_lived = make_tree effective_max in

  let depth = ref min_depth in
  while !depth <= effective_max do
    let d = !depth in
    let iterations = 1 lsl (effective_max - d + min_depth) in
    let total = ref 0 in
    for _ = 1 to iterations do
      total := !total + check_tree (make_tree d)
    done;
    Printf.printf "%d\t trees of depth %d\t check: %d\n" iterations d !total;
    depth := d + 2
  done;

  Printf.printf "long lived tree of depth %d\t check: %d\n" effective_max (check_tree long_lived)
