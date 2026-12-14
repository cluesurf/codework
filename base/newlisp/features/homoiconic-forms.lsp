(set 'form '(+ 2 3))
(println (first form))

(setf (form 0) '*)
(println form)
(println (eval form))
