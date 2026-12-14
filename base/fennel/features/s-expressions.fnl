(fn factorial [number]
  (if (<= number 1)
      1
      (* number (factorial (- number 1)))))

(print (factorial 5))
(print (factorial 0))
