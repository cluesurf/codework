(let [scale 3
      form `(* ~scale ~'x)
      evaluated (eval `(let [~'x 5] ~form))]
  (println (second form)) ; => 3
  (println form)          ; => (clojure.core/* 3 x)
  (println evaluated))    ; => 15
