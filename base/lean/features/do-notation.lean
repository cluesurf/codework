def addParsed (first second : String) : Option Int := do
  let x ← first.toInt?
  let y ← second.toInt?
  pure (x + y)

def validSum : Option Int := addParsed "12" "30"
def failedSum : Option Int := addParsed "12" "bad"
