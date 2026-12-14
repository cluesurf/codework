let () =
  let run_count = ref 0 in
  let deferred_total =
    lazy
      (incr run_count;
       7 * 6)
  in
  assert (!run_count = 0);
  let first = Lazy.force deferred_total in
  assert (first = 42 && !run_count = 1);
  let second = Lazy.force deferred_total in
  assert (second = 42 && !run_count = 1);
  Printf.printf "%d (runs=%d)\n" second !run_count
