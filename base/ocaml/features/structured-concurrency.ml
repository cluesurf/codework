(* Uses OCaml 5's Eio library for structured concurrency scopes. *)
let scoped_sum () =
  Eio.Switch.run @@ fun _sw ->
  let left, right =
    Eio.Fiber.pair
      (fun () -> 2 * 21)
      (fun () -> 1 + 1)
  in
  left + right

let () =
  Eio_main.run @@ fun _env ->
  let total = scoped_sum () in
  assert (total = 44);
  Printf.printf "%d\n" total
