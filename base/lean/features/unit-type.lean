def recordPing : Unit :=
  ()

def verifyUnit : Bool :=
  let done : Unit := recordPing
  done == ()

theorem uniqueUnit : recordPing = () :=
  rfl
