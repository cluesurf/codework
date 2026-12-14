module UnitType

let record_ping () : unit = ()

let verify_unit () : bool =
  let done_value : unit = record_ping () in
  done_value = ()

let check_unit () : Lemma (verify_unit () == true) = ()
