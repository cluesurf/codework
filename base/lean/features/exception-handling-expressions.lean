def parseStrict (text : String) : IO Int :=
  match text.toInt? with
  | some value => pure value
  | none => throw (IO.userError s!"invalid integer: {text}")

def parseOrDefault (text : String) (fallback : Int) : IO Int :=
  try
    parseStrict text
  catch _ =>
    pure fallback

def demo : IO (Int × Int) := do
  let first ← parseOrDefault "42" 0
  let second ← parseOrDefault "bad" 0
  pure (first, second)
