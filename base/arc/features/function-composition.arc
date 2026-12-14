(def increment (x) (+ x 1))
(def square (x) (* x x))

(let combined (compose square increment)
  (prn (combined 4))
  (prn (square:increment 4)))
