module UnitType

recordPing : ()
recordPing = ()

verifyUnit : Bool
verifyUnit =
  let done : () = recordPing
  in done == ()
