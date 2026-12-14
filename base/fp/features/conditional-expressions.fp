# Nested conditional forms select a tier directly as an expression
Def tier = (ge o [id, ~30] -> ~"hot" ;
           (ge o [id, ~15] -> ~"mild" ; ~"cold"))

tier : 32
tier : 20
tier : 8
