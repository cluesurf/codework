(* The single-inhabitant unit type has one value () that compares equal to itself. *)
let record_ping () : unit = ();;

let verify_unit () =
  let done_val = record_ping () in
  done_val = ();;

let () =
  assert (verify_unit ());
  Printf.printf "%b\n" (verify_unit ());;
