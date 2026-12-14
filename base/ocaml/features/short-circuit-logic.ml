let safe_divides divisor dividend =
  divisor <> 0 && dividend mod divisor = 0

let () =
  let probe_count = ref 0 in
  let probe_side_effect () =
    incr probe_count;
    true
  in
  assert (not (safe_divides 0 10));
  assert (true || probe_side_effect ());
  assert (!probe_count = 0);
  Printf.printf "probe_count=%d\n" !probe_count
