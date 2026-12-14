def findCity (code : String) : Option String :=
  if code == "BKY" then some "Berkeley" else none

def cityOrUnknown (code : String) : String :=
  match findCity code with
  | some city => city
  | none => "unknown"

#eval cityOrUnknown "BKY"
#eval cityOrUnknown "ZZZ"
