(def factorial (n)
  (if (<= n 1) 1 (* n (factorial (- n 1)))))

(prn (expt 2 100))
(prn (factorial 30))
