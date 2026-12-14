let run_with_cleanup should_fail log =
  Fun.protect
    ~finally:(fun () -> log := !log @ [ "closed" ])
    (fun () ->
      log := !log @ [ "open" ];
      if should_fail then failwith "operation failed")

let () =
  let ok_log = ref [] in
  run_with_cleanup false ok_log;
  assert (!ok_log = [ "open"; "closed" ]);
  let fail_log = ref [] in
  (try run_with_cleanup true fail_log with Failure _ -> ());
  assert (!fail_log = [ "open"; "closed" ])
