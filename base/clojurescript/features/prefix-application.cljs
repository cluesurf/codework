(defn compute-scaled [a b c]
  (* (+ a b) c))

(assert (= (compute-scaled 3 4 5) 35))
(js/console.log (compute-scaled 3 4 5))
