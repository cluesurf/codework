type session = { id : int; token : string }

let () =
  let running = Atomic.make true in
  let ticks = Atomic.make 0 in
  let worker = Domain.spawn (fun () ->
    while Atomic.get running do
      Atomic.incr ticks
    done)
  in
  let live = ref { id = 0; token = "seed" } in
  for i = 1 to 100_000 do
    let transient = { id = i; token = "tmp" } in
    if i mod 1000 = 0 then live := transient
  done;
  Atomic.set running false;
  Domain.join worker;
  Printf.printf "live=%d ticks=%d\n" !live.id (Atomic.get ticks)
