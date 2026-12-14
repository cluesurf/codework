def formatPort (maybePort : Option Nat) : String :=
  if let some port := maybePort then
    s!":{port}"
  else
    "default"

def explicitPort : String := formatPort (some 8080)
def defaultPort : String := formatPort none
