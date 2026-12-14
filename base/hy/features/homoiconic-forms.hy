(import hy)

(setv form '(+ 2 3))
(setv operator (get form 0))
(setv transformed
  (hy.models.Expression [(hy.models.Symbol "*") #* (cut form 1)]))

(print operator)              ; => hy.models.Symbol('+')
(print (hy.repr transformed)) ; => '(* 2 3)
(print (hy.eval transformed)) ; => 6
