module CustomElaborators

import Language.Reflection

%language ElabReflection

%macro
doubleTerm : TTImp -> Elab Nat
doubleTerm expr = check `(~(expr) + ~(expr))

fortyTwo : Nat
fortyTwo = doubleTerm `(21)

fourteen : Nat
fourteen = doubleTerm `(3 + 4)
