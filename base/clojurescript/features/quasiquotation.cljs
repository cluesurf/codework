(let [scale 3
      form `(~'* ~scale ~'x)
      eval-mul (fn [[_ factor _] x] (* factor x))]
  (assert (= form '(* 3 x)))
  (assert (= (eval-mul form 5) 15)))
