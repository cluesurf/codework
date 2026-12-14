def findCity (code : String) : Option String :=
  if code = "BKY" then Some "Berkeley" else None

def cityOrDefault (code : String) : String :=
  match findCity code with
  | Some name => name
  | None => "unknown"
  end

#eval (cityOrDefault "BKY", cityOrDefault "ZZZ")
