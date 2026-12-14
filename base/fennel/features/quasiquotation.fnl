(macro scale-expression [factor variable]
  (local form `(* ,factor ,variable))
  (assert (= (length form) 3))
  (assert (= (. form 2) factor))
  form)

(local x 5)
(print (scale-expression 3 x))
