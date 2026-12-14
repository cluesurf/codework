type resource_handle = { mutable active : bool }

let create_and_drop cleanup_log =
  let handle = { active = true } in
  Gc.finalise (fun _ -> cleanup_log := !cleanup_log @ [ "released" ]) handle;
  handle.active <- false

let () =
  let cleanup_log = ref [] in
  create_and_drop cleanup_log;
  Gc.full_major ();
  assert (!cleanup_log = [ "released" ]);
  print_endline (String.concat ", " !cleanup_log)
