let threaded_sum left_values right_values =
  let left_slot = ref 0 in
  let right_slot = ref 0 in
  let sum values = List.fold_left ( + ) 0 values in
  let left_thread = Thread.create (fun () -> left_slot := sum left_values) () in
  let right_thread = Thread.create (fun () -> right_slot := sum right_values) () in
  Thread.join left_thread;
  Thread.join right_thread;
  !left_slot + !right_slot

let () =
  let total = threaded_sum [ 1; 2; 3 ] [ 4; 5; 6 ] in
  assert (total = 21);
  Printf.printf "%d\n" total
