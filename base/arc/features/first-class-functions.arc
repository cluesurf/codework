(def add-one (x) (+ x 1))
(def square (x) (* x x))

(with (ops (list add-one square) value 3)
  (each op ops
    (= value (op value)))
  (prn value))
