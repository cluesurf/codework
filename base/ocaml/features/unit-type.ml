let record_ping () : unit = ()

let verify_unit () =
  let result = record_ping () in
  result = ()

let () =
  assert (verify_unit ());
  Printf.printf "%b\n" (verify_unit ())
