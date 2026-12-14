def recordPing : Unit :=
  ()

def verifyUnit : Bool :=
  let done := recordPing
  done == ()

#eval verifyUnit -- true
