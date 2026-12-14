let copy_range ~from:start_index ~until:end_index =
  end_index - start_index

let () =
  Printf.printf "%d\n" (copy_range ~from:3 ~until:10);
  Printf.printf "%d\n" (copy_range ~from:0 ~until:4)
