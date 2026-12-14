-- Syntax objects carry lexical hygiene scopes, so the macro's `scratch` never shadows the caller's.
macro "captureSafe(" expr:term ")" : term =>
  `(let scratch := 100
    let _ := scratch
    $expr)

def hygienicResult : Nat :=
  let scratch := 7
  captureSafe(scratch + 1)

theorem hygieneVerified : hygienicResult = 8 :=
  rfl
