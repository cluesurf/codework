let sum_slice items =
  Dynarray.fold_left ( + ) 0 items

let () =
  let items = Dynarray.of_list [2; 4; 6] in
  let total = sum_slice items in
  Dynarray.add_last items 8;
  Printf.printf "sum=%d len=%d\n" total (Dynarray.length items)
