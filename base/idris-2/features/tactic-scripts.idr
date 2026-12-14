module TacticScripts

import Language.Reflection

%language ElabReflection

solveRefl : {0 x : a} -> Elab (x = x)
solveRefl = check `(Refl)

addZero : (n : Nat) -> n + 0 = n
addZero Z = %runElab solveRefl
addZero (S k) = rewrite addZero k in %runElab solveRefl
