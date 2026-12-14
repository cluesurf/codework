-- Custom command attribute macro rewriting the annotated function to double its result.
syntax "@doubleResult " "def " ident bracketedBinder* " : " term " := " term : command
macro_rules
  | `(@doubleResult def $name $params* : $retType := $body) =>
    `(def $name $params* : $retType := ($body) * 2)

@doubleResult def add (a b : Int) : Int :=
  a + b

theorem doubledChecks : add 3 4 = 14 ∧ add 5 0 = 10 :=
  ⟨rfl, rfl⟩
