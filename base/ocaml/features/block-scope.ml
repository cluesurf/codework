let block_scope_demo () =
  let total = 10 in
  let inner_total =
    let total = 25 in
    total
  in
  (inner_total, total)

let () =
  let inner_total, outer_total = block_scope_demo () in
  assert (inner_total = 25 && outer_total = 10);
  Printf.printf "(%d, %d)\n" inner_total outer_total
