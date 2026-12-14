(import itertools [islice])

(defn fibonacci []
  (setv [current following] [0 1])
  (while True
    (yield current)
    (setv [current following] [following (+ current following)])))

(print (list (islice (fibonacci) 6))) ; => [0, 1, 1, 2, 3, 5]
