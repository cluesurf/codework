(defn factorial-tail [n accumulator]
  (if (<= n 1)
    accumulator
    (recur (dec n) (* n accumulator))))

;; Placing `recur` outside tail position is rejected at compile time:
;; (defn bad-factorial [n]
;;   (if (<= n 1) 1 (* n (recur (dec n)))))

(println (factorial-tail 5 1)) ; => 120
