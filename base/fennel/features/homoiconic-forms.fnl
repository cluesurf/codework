(macro swap-operator []
  (local form `(+ 2 3))
  (assert (= (tostring (. form 1)) "+"))
  (list (sym :*) (. form 2) (. form 3)))

(print (swap-operator))
