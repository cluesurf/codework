module Quasiquotation

import Language.Reflection

%language ElabReflection

buildScaled : Nat -> TTImp -> TTImp
buildScaled scale varExpr =
  let scaleExpr = IPrimVal EmptyFC (BI (cast scale))
  in `(~(scaleExpr) * ~(varExpr))

%macro
scaleByThree : TTImp -> Elab Nat
scaleByThree varExpr = check (buildScaled 3 varExpr)

scaledResult : Nat
scaledResult =
  let x : Nat = 5
  in scaleByThree `(x)
