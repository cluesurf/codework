(* Profile with built-in instrumentation:
   [ocamlcp -p a integrated-profiler-and-tracer.ml -o fib && ./fib && ocamlprof integrated-profiler-and-tracer.ml]
   Or capture runtime traces in OCaml 5 with [OCAML_RUNTIME_EVENTS_START=1]. *)
let rec fib n =
  if n <= 1 then n else fib (n - 1) + fib (n - 2)

let () =
  let value = fib 30 in
  assert (value = 832040);
  Printf.printf "%d\n" value
