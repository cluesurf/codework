(defn sum-to-step [n accumulator]
  (if (zero? n)
    accumulator
    #(sum-to-step (dec n) (+ accumulator n))))

(defn sum-to [n accumulator]
  (trampoline sum-to-step n accumulator))

(println (sum-to 10 0))     ; => 55
(println (sum-to 100000 0)) ; => 5000050000
