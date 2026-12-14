def record_ping (_: ()) : () =
  ()

def verify_unit : bool =
  let done = record_ping ()
  in done == ()

entry main : bool =
  verify_unit
