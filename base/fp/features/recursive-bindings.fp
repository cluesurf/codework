# Recursive function definitions refer to themselves in their own body
Def eq0 = eq o [id, ~0]
Def sub1 = - o [id, ~1]
Def factorial = (eq0 -> ~1 ; * o [id, factorial o sub1])

factorial : 5
