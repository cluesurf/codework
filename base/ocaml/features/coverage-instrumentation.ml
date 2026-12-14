(* Run with Bisect_ppx coverage instrumentation:
   [dune runtest --instrument-with bisect_ppx && bisect-ppx-report summary]
   Testing only the positive input records 1 hit on the positive branch and 0 on the negative branch. *)
let classify n =
  if n > 0 then "positive"
  else "non-positive"

let () =
  assert (classify 5 = "positive")
