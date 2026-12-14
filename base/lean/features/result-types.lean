def parsePort (text : String) : Except String Nat :=
  match text.toNat? with
  | none => Except.error "invalid port"
  | some port =>
    if port >= 1 && port <= 65535 then
      Except.ok port
    else
      Except.error "out of range"
