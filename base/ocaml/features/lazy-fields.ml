type report = { summary : string Lazy.t }

let () =
  let compute_count = ref 0 in
  let report =
    {
      summary =
        lazy
          (incr compute_count;
           "total=42");
    }
  in
  assert (!compute_count = 0);
  let first = Lazy.force report.summary in
  let second = Lazy.force report.summary in
  assert (first = "total=42" && second = "total=42");
  assert (!compute_count = 1);
  Printf.printf "%s (computes=%d)\n" second !compute_count
