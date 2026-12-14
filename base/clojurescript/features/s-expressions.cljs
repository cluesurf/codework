(defn factorial [n]
  (if (<= n 1)
    1
    (* n (factorial (dec n)))))

(assert (= (factorial 5) 120))
(js/console.log (factorial 5))
