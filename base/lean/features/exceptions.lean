def parsePositive (text : String) : IO Int := do
  match text.toInt? with
  | some value =>
    if value > 0 then
      pure value
    else
      throw (IO.userError "value must be positive")
  | none =>
    throw (IO.userError "invalid integer")

def safePositive (text : String) : IO Int :=
  try
    parsePositive text
  catch _ =>
    pure 0

def runDemo : IO (Int × Int) := do
  pure (← safePositive "12", ← safePositive "-4")
