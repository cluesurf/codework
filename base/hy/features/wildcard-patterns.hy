(defn middle [triple]
  (match triple
    [_ y _] y))

(print (middle #(1 42 9)))       ; => 42
(print (middle #("a" "b" "c")))  ; => b
