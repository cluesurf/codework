def activeValue : Nat :=
  /- Outer block comment disabling old logic:
     /- Inner nested block comment:
        let broken := 1 + "oops"
     -/
     still safely inside the outer block comment
  -/
  42

def result : Nat :=
  activeValue
