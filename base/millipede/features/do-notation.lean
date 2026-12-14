def parseInt (text : String) : Option Int :=
  text.toInt?

def addParsed (a b : String) : Option Int := do
  let x ← parseInt a
  let y ← parseInt b
  pure (x + y)

#eval (addParsed "12" "30", addParsed "12" "bad")
