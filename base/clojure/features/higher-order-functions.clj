(defn apply-twice [f value]
  (f (f value)))

(def plus-six (apply-twice #(+ % 3) 4))
(def quadrupled (apply-twice #(* % 2) 3))

(println plus-six)   ; => 10
(println quadrupled) ; => 12
