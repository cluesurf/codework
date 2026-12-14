(* OCaml 5 Atomic operations synchronize memory across domains via sequential consistency. *)
let () =
  let payload = ref 0 in
  let ready = Atomic.make false in
  let producer =
    Domain.spawn (fun () ->
      payload := 42;
      Atomic.set ready true)
  in
  while not (Atomic.get ready) do
    Domain.cpu_relax ()
  done;
  let observed = !payload in
  Domain.join producer;
  assert (observed = 42);
  Printf.printf "%d\n" observed
