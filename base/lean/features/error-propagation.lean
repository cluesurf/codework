def parsePort (raw : String) : Except String Nat :=
  match raw.toNat? with
  | some port => Except.ok port
  | none => Except.error "invalid port"

def checkPrivileged (port : Nat) : Except String Nat :=
  if port < 1024 then
    Except.error "privileged port"
  else
    Except.ok port

def openPort (raw : String) : Except String Nat := do
  let port ← parsePort raw
  checkPrivileged port

def validPort : Except String Nat := openPort "8080"
def blockedPort : Except String Nat := openPort "80"
