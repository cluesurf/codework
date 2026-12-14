(* Uses OCaml 5's Domainslib.Task work-stealing scheduler pool. *)
module Task = Domainslib.Task

let sum_squares_parallel count =
  let pool = Task.setup_pool ~num_domains:3 () in
  let total =
    Task.run pool (fun () ->
      let promises =
        List.init count (fun index ->
          let n = index + 1 in
          Task.async pool (fun () -> n * n))
      in
      List.fold_left (fun acc promise -> acc + Task.await pool promise) 0 promises)
  in
  Task.teardown_pool pool;
  total

let () =
  assert (sum_squares_parallel 4 = 30);
  assert (sum_squares_parallel 16 = 1496);
  Printf.printf "%d\n" (sum_squares_parallel 16)
